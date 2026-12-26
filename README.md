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

On a phone, hold it sideways: lean with the two round buttons on the left, and use the yellow pedal to go, the red one to brake and the arrow above them to turn around.

## What's in it

- A different hand-coded background and tune for each of the fifty stages, from a sunset park to a black hole
- Fifty stages that climb from easy to hard, all the same length
- Gold, silver and bronze times to beat on every track
- A garage where you change the dog (head, body, ears, tail, hat, neckwear, glasses, coat) and build the bike (shape, handlebars, exhaust, wheels, colours, stickers)
- Loops, speed boards, kickers, moving platforms, conveyor belts, springs, ice, rafts, lifts, crumbling bridges, geysers, spinning bubbles, portals, locked gates and low gravity, as well as zigzag descents where you have to turn around
- A leaderboard for each track, and a ghost of its fastest rider
- Original art drawn in code on a canvas, music and engine sound made with Web Audio, and recordings of real dogs

Names, times and ghosts are public: everyone who plays sees the same leaderboard. It is stored in a Supabase database, set up with `supabase-setup.sql`. If the database cannot be reached, times are kept in your browser and sent later. The version hosted on claude.ai has its own separate leaderboard.

## How the code is laid out

Everything is in `index.html`. The part between `SIM-START` and `SIM-END` holds the physics and the levels, and doesn't touch the page, so it can also run in Node.

## Sound credits

The dog sounds are recordings from [Freesound](https://freesound.org), trimmed, evened out in volume and raised in pitch:

- Bark: ["dog barking 4 (the cutest brown dog ever)"](https://freesound.org/people/Tomlija/sounds/103076/) by Tomlija, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/), shortened and filtered
- Howl: ["dog howling.wav"](https://freesound.org/people/simcotter/sounds/115357/) by simcotter, [CC0](https://creativecommons.org/publicdomain/zero/1.0/), shortened and filtered
- Whine: ["Whining Dog"](https://freesound.org/people/Breviceps/sounds/462660/) by Breviceps, [CC0](https://creativecommons.org/publicdomain/zero/1.0/)
