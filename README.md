# Miel

> *Miel* — Spanish for honey.

![Miel in a terminal](assets/preview.svg)

A dark terminal colour scheme in honey and amber tones: a warm near-black
background, honey, amber and straw yellows, caramel and tan browns and a soft
brick red. Warm and low-glare, tuned to stay readable during long sessions.

It ships themes for **foot**, **kitty**, **alacritty**, **btop** and **fastfetch**, a
**starship** prompt that only uses ANSI colours (so it follows Miel or any other
theme), and a **zsh** snippet for keeping Miel when you log in over SSH.

## Palette

![Miel palette](assets/palette.svg)

| Role | Normal | Bright |
|---|---|---|
| Background | `#1c1810` | |
| Foreground | `#e6dbc0` | |
| 0 black — umber | `#2b251a` | `#5c5240` |
| 1 red — brick | `#c96261` | `#cf8484` |
| 2 green — caramel | `#cb9a67` | `#d1ae89` |
| 3 yellow — honey | `#e4a828` | `#e1b454` |
| 4 blue — tan | `#a3876f` | `#b19c8a` |
| 5 magenta — amber | `#d78c2c` | `#d69e55` |
| 6 cyan — straw | `#c9b473` | `#d1c294` |
| 7 white — parchment | `#cfc6b0` | `#f3ecdc` |
| Selection / cursor | `#715110` | `#e1b454` |

Only warm colours — honey, amber, straw, caramel and tan — with a soft brick red
for errors. No greens or blues: the "green" and "blue" slots are caramel and tan. Every foreground colour (except the intentionally dim grey used
for hints) reaches at least 4.5:1 against the background.

## Installation

**foot**
```sh
mkdir -p ~/.config/foot/themes && cp foot/miel.ini ~/.config/foot/themes/miel
# in ~/.config/foot/foot.ini, [main] section:
#   include=~/.config/foot/themes/miel
```

**kitty**
```sh
cp kitty/miel.conf ~/.config/kitty/miel.conf
echo 'include miel.conf' >> ~/.config/kitty/kitty.conf
```

**alacritty**
```sh
cp alacritty/miel.toml ~/.config/alacritty/miel.toml
# in ~/.config/alacritty/alacritty.toml:
#   [general]
#   import = ["~/.config/alacritty/miel.toml"]
```

**btop**
```sh
mkdir -p ~/.config/btop/themes && cp btop/miel.theme ~/.config/btop/themes/
# in ~/.config/btop/btop.conf:  color_theme = "miel"
```

**fastfetch**
```sh
mkdir -p ~/.config/fastfetch/themes && cp fastfetch/miel.jsonc ~/.config/fastfetch/themes/
fastfetch -c ~/.config/fastfetch/themes/miel.jsonc
```

**starship** (requires a [Nerd Font](https://www.nerdfonts.com/))
```sh
cp starship/starship.toml ~/.config/starship.toml
```

**zsh-syntax-highlighting** (optional) — add `zsh/miel-highlight.zsh` to your `~/.zshrc`,
after the plugin is sourced, so valid commands stand apart from unknown ones (red).

**SSH** — copy the contents of `zsh/miel-ssh.zsh` into the server's `~/.zshrc`.
Your local terminal must accept OSC 4/10/11 escape sequences (foot, kitty, alacritty,
WezTerm, GNOME Terminal and Konsole do). It is not applied inside tmux.

## See also

- [Tinto](https://github.com/fernandoarmengoldev/tinto-theme) — red wine tones
- [Musgo](https://github.com/fernandoarmengoldev/musgo-theme) — moss and forest tones

## License

[MIT](LICENSE)
