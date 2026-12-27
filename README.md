# fire

A fire animation that runs in your terminal.
It's one fish script with awk doing the work.

Made for a Hack Club program.

![demo](demo.gif)

## Run it

You need:

- fish
- awk
- a terminal with truecolor support

```sh
fish fire.fish
```

## Controls

| key | what it does |
| --- | --- |
| `>` or `.` | stronger fire |
| `<` or `,` | weaker fire |
| `a` | wind blows left |
| `d` | wind blows right |
| `s` | stop the wind |
| `p` | pause |
| `q` or `Ctrl+C` | quit |

There are 5 power levels and it starts at 3.
Each level has its own colors (the top two burn blue).

## How it works

The bottom row gets random sparks every frame.
Every pixel above takes the average of the pixels under it and loses a bit of heat.
That's what makes the flames rise and fade.

Each character is a `▀` with separate top and bottom colors.
This gives twice the vertical resolution.

The size is read once at startup.
Restart it if you resize the window.

## AI usage

AI was used to write this README and to turn my screen recording into the demo GIF.
