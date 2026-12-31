# OpenChange

An open-source automatic tool changer for the spindle you already have. It holds ER collet nuts in a rack and
uses the spindle's own rotation to unscrew one tool and thread on the next, so no ATC spindle, drawbar or
air is needed.

![The six-tool rack on a CNC with the spindle above it](docs/images/rack.jpg)

| One ER11 tool pocket | Six steel balls catch the collet nut |
|---|---|
| ![ER11 tool pocket](docs/images/pocket.jpg) | ![Inside a pocket](docs/images/inside.jpg) |

## Status

- **ER11:** tested with two pockets. The macro is here. CAD and print files are being finished.
- **ER20:** The 3D files are nearly done but untested. The tool change macro hasn't been adapted for ER20 yet.
  Tested files and an updated macro are coming.

## How it works

1. **Spin up.** The spindle stops above an empty pocket and spins in reverse.
2. **Let go.** It drops in. Six steel balls catch the nut, and the spindle unscrews itself.
3. **Thread on.** Over the next tool, it presses down and screws into the nut.
4. **Tighten.** It spins up and drops in once more. Momentum locks the tool.

## Parts

ER11 quantities, counted from the CAD model. They may change before the files are released.

![Exploded view with numbered parts](docs/images/exploded.webp)

| No. | Part | 4-tool | 6-tool |
|--:|---|--:|--:|
| 1 | Housing | 1 | 1 |
| 2 | Top plate (aluminum) | 1 | 1 |
| 3 | Base plate (aluminum) | 1 | 1 |
| 4 | Platform | 4 | 6 |
| 5 | Aluminum ring | 4 | 6 |
| 6 | Retaining plate | 4 | 6 |
| 7 | Steel ball, 5 mm | 24 | 36 |
| 8 | Spring | 16 | 24 |
| 9 | Standoff | 16 | 24 |
| 10 | M2 x 10 button head screw | 12 | 18 |
| 11 | M2 nut | 12 | 18 |
| 12 | M3 x 8 countersunk screw | 16 | 24 |
| 13 | M3 x 10 countersunk screw | 16 | 24 |

## Build guide

[docs/build-guide.md](docs/build-guide.md), or the Build it tab on the
[project page](https://engineering.cbfpv.com/openchange#build).

## Macro setup

The macro is for [FluidNC](http://wiki.fluidnc.com/). See [macro/README.md](macro/README.md). The project page has
an editor that fills in your pocket positions for you.

**Check every position for your machine, do the first run slowly with nothing in the way, and keep your hand on
the emergency stop.**

## Known limits

- The macro is for FluidNC.
- So far it has been tested on ER11 with two pockets.
- After a restart, the controller forgets the loaded tool and its length. Set the tool number and measure again.
- Streaming a job with a tool change from the web page stalled for me. Running it from the controller's own
  storage worked.

## Site, support and problems

- Project page and kits: <https://engineering.cbfpv.com/openchange>
- Support the project: <https://paypal.me/ChristopherBunt>
- Problems and ideas: open an [issue](https://github.com/chrisbunt37/OpenChange/issues). Say which spindle, how
  many tools, your controller and firmware version, and what happened. Remove Wi-Fi names and passwords from any
  config you paste.

MIT license. See [LICENSE](LICENSE).
