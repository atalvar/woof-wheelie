-- Woof Wheelie: public leaderboard and ghosts.
-- Paste all of this into the Supabase SQL Editor and press Run. Safe to run more than once.

create table if not exists public.rides (
  id       bigint generated always as identity primary key,
  player   uuid not null,              -- random code kept in the player's browser, never readable by others
  name     text not null,
  name_key text not null,              -- lower-case name, so "Rex" and "rex" are one rider
  track    text not null,
  season   int  not null,              -- raised by the game to clear every leaderboard
  t        numeric(7,3) not null,      -- seconds
  ghost    jsonb not null,             -- bike positions, 20 per second
  set_at   timestamptz not null default now(),
  unique (player, name_key, track, season)
);
create index if not exists rides_board on public.rides (season, track, t);

-- Everyone may read the leaderboard, but not the "player" code. Nobody may write to the table directly.
alter table public.rides enable row level security;
drop policy if exists "read rides" on public.rides;
create policy "read rides" on public.rides for select to anon, authenticated using (true);
revoke all on public.rides from anon, authenticated;
grant select (id, name, track, season, t, ghost) on public.rides to anon, authenticated;

-- The only way to add a time. It checks the ride and keeps each rider's best.
create or replace function public.submit_ride(
  p_player uuid, p_name text, p_track text, p_season int, p_t numeric, p_ghost jsonb
) returns boolean
language plpgsql security definer set search_path = '' as $$
declare
  v_name text := btrim(p_name);
begin
  if p_player is null or v_name is null or char_length(v_name) not between 1 and 16 then
    raise exception 'bad player';
  end if;
  if p_track is null or p_track !~ '^[a-z]?[0-9]{1,5}$' or p_season is null or p_season not between 1 and 1000 then
    raise exception 'bad track';
  end if;
  if p_t is null or p_t < 4 or p_t > 600 then
    raise exception 'bad time';
  end if;
  if p_ghost is null or jsonb_typeof(p_ghost) <> 'array' or pg_column_size(p_ghost) > 2000000 then
    raise exception 'bad ghost';
  end if;
  -- the recording has to be as long as the claimed time
  if abs((jsonb_array_length(p_ghost) - 1) / 20.0 - p_t) > 0.2 then
    raise exception 'ghost does not match time';
  end if;
  -- stops a flood of fake riders from filling the free database
  if (select count(*) from public.rides) >= 10000 and not exists (
    select 1 from public.rides r where r.player = p_player and r.name_key = lower(v_name)
      and r.track = p_track and r.season = p_season) then
    raise exception 'leaderboard is full';
  end if;

  insert into public.rides as r (player, name, name_key, track, season, t, ghost)
  values (p_player, v_name, lower(v_name), p_track, p_season, p_t, p_ghost)
  on conflict (player, name_key, track, season) do update
    set t = excluded.t, name = excluded.name, ghost = excluded.ghost, set_at = now()
    where excluded.t < r.t;
  return found;
end $$;

revoke all on function public.submit_ride(uuid, text, text, int, numeric, jsonb) from public;
grant execute on function public.submit_ride(uuid, text, text, int, numeric, jsonb) to anon, authenticated;
