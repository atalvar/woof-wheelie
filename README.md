# Woof Wheelie

A physics motorbike game for the browser. You're a scruffy dog in goggles on a motorbike with very soft suspension. Collect every bone, then ride home to the kennel. Bump your head or touch water and the run is over.

## Play

Open `index.html` in a browser. There is nothing to install or build.

| Key | Action |
|---|---|
| Up / W | Go |
| Down / S | Brake |
| Left, Right / A, D | Lean |
| Space | Turn around |
| R | Restart |
| Esc / P | Pause |

Touch buttons appear on phones and tablets.

## What's in it

- Six levels and 23 random tracks, all built from irregular terrain
- A different setting for each level: park, desert, seaside, snow, city and night forest
- A leaderboard for each track, and a ghost of its fastest rider
- Original art drawn in code on a canvas, and sound made with Web Audio

Opened from this repository, the game keeps times in your own browser. The shared leaderboard works only in the version hosted on claude.ai.

## How the code is laid out

Everything is in `index.html`. The part between `SIM-START` and `SIM-END` holds the physics, the levels and the track generator, and doesn't touch the page, so it can also run in Node.
