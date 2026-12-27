# Hyper Cobalt for Omarchy

Electric blue and warm amber over flat black, with three moving backgrounds. One of the ten Hyper themes.

![Hyper Cobalt on an Omarchy desktop](preview.png)

## Install

```bash
omarchy theme install https://github.com/krzemienski/omarchy-hyper-cobalt-theme
```

It switches to the theme at once. `omarchy theme bg next` shows the next background.

## The backgrounds

| ![dot sea](media/01-dot-sea.webp) | ![night traffic](media/02-night-traffic.webp) | ![plasma globe](media/03-plasma-globe.webp) |
|---|---|---|
| **Dot sea.** A sheet of blue points rolling like deep water, amber on the highest crests. | **Night traffic.** A city from the air: dim blue streets to the horizon, amber and blue-white lights streaming. | **Plasma globe.** Thin branching arcs wandering from a bright core to the glass, amber where they touch it. |

Each is a 4K loop of 20 seconds, 24 frames a second, with no visible seam. The video stops while a window is full screen; the first frame is also there as a still picture.

## Colours

| | |
|---|---|
| Background | `#000000` |
| Text | `#F0F5FF` |
| Main colour | `#3D7DFF` |
| Second colour | `#FFB454` |

Every text colour has a contrast of at least 4.5:1 on the background.

## Extras: Claude Code, Oh My Pi and Ghostty

Omarchy colours its own apps. These files are for using the theme elsewhere, or for keeping it in one app when you change Omarchy's theme. Omarchy keeps the whole repository in `~/.config/omarchy/themes/hyper-cobalt` when you install it with the address above; if you installed it by name, clone the repository to get them.

```bash
cd ~/.config/omarchy/themes/hyper-cobalt/extras

# Claude Code: then choose it with /theme
mkdir -p ~/.claude/themes && cp claude/hyper-cobalt.json ~/.claude/themes/

# Oh My Pi
mkdir -p ~/.omp/agent/themes && cp omp/hyper-cobalt.json ~/.omp/agent/themes/
omp config set theme.dark hyper-cobalt

# Ghostty, with a dim moving glow behind the text: then put "theme = hyper-cobalt" in ~/.config/ghostty/config
mkdir -p ~/.config/ghostty/themes ~/.config/ghostty/shaders
cp ghostty/hyper-cobalt ~/.config/ghostty/themes/ && cp ghostty/hyper-cobalt.glsl ~/.config/ghostty/shaders/
```

For Ghostty without the glow, leave out the last line of the theme file (`custom-shader`).

## License

MIT, see [LICENSE](LICENSE). The backgrounds are drawn by code written for these themes; no photographs or artwork of others are in them.
