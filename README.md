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

- Six levels and 55 random tracks. Many are zigzag descents: curved walls send you back the other way, so you have to turn around
- A different setting for each level: park, desert, seaside, snow, city and night forest
- A leaderboard for each track, and a ghost of its fastest rider
- Original art drawn in code on a canvas, engine sound made with Web Audio, and recordings of real dogs

Opened from this repository, the game keeps times in your own browser. The shared leaderboard works only in the version hosted on claude.ai.

## How the code is laid out

Everything is in `index.html`. The part between `SIM-START` and `SIM-END` holds the physics, the levels and the track generator, and doesn't touch the page, so it can also run in Node.

## Sound credits

The dog sounds are recordings from [Freesound](https://freesound.org), trimmed, evened out in volume and raised in pitch:

- Barks: ["dog barking.wav"](https://freesound.org/people/Tomlija/sounds/97392/) and ["dog barking 4 (the cutest brown dog ever)"](https://freesound.org/people/Tomlija/sounds/103076/) by Tomlija, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/)
- Howl: ["dog howling.wav"](https://freesound.org/people/simcotter/sounds/115357/) by simcotter, [CC0](https://creativecommons.org/publicdomain/zero/1.0/)
- Whine: ["Whining Dog"](https://freesound.org/people/Breviceps/sounds/462660/) by Breviceps, [CC0](https://creativecommons.org/publicdomain/zero/1.0/)
