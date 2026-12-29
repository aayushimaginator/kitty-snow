# kitty-snow

Falling snow and a theme-coloured blaze cursor trail for kitty because claude looked good in it.

![demo](demo.gif)

## Features

- Three layers of snow, drawn only over dark areas
- Optional mouse swirl: flakes spiral around your pointer
- Blaze cursor trail
- Colours follow the kitty theme (tested with DankMaterialShell)
- Snow pauses when kitty is unfocused

## Requirements

- kitty 0.49 or newer (tested on 0.51.1)

## Install: snow only

```sh
mkdir -p ~/.config/kitty/shaders
cp snow.slang snow.pipeline cursor-trail-blaze.slang ~/.config/kitty/shaders/
printf '\ncustom_shaders snow\n' >> ~/.config/kitty/kitty.conf
```

Restart kitty. The trail stays off unless `cursor_trail` is set.

## Install: snow and blaze trail

Do the steps above, then:

```sh
printf '\ncursor_trail 1\n' >> ~/.config/kitty/kitty.conf
```

Restart kitty.

## Mouse swirl (optional)

Off by default. Set `var float SWIRL = 40.0` in `snow.pipeline`, copy it to `~/.config/kitty/shaders/`, then restart kitty.

## Tuning

Restart kitty after a change.

### `snow.slang`

| Change | Find | Effect |
| --- | --- | --- |
| Amount | `<= 0.7` | Lower gives more flakes |
| Layers | `i <= 3` | More layers, denser snow |
| Fall speed | `15.0 + n * 12.0` | Pixels per second |
| Sway | `* 15.0;` | Sideways drift in pixels |
| Flake size | `1.0 + n * 0.7` | Radius in pixels |
| Spacing | `30.0 + n * 20.0` | Larger gives sparser snow |
| Opacity | `snow * 0.5` | 0 to 1 |
| Dark limit | `0.02, 0.12` | Raise to snow over brighter areas |
| Tint | `d.cursor_color.rgb, 0.5` | 0 is white, 1 is cursor colour |
| Swirl strength | `SWIRL = 0.0` in `snow.pipeline` | 0 is off, 40 is on, negative reverses |
| Swirl reach | `150.0` | Radius in pixels |

### `snow.pipeline`

| Change | Find | Effect |
| --- | --- | --- |
| Trail lifetime | `DURATION = 0.3` | Seconds |
| Trail frame interval | `animation_step 16` | Milliseconds, lower is smoother |

### `cursor-trail-blaze.slang`

The trail uses `d.cursor_color` for the fill and `d.foreground` for the edge. Replace them for fixed colours.

### `kitty.conf`

| Option | Effect |
| --- | --- |
| `cursor_trail 1` | Milliseconds the cursor rests before a jump leaves a trail; 0 is off |
| `cursor_trail_decay 0.15 0.6` | Fast and slow catch-up in seconds |
| `cursor_trail_start_threshold 0` | Minimum cells moved before a trail starts |

## Theme colours

With DankMaterialShell, enable its kitty template and add `include dank-theme.conf` to `kitty.conf`.

## Tested on

Ubuntu 26.04.1, niri 26.04, Intel Core Ultra 5 125U (integrated graphics), 1920x1200 at 60 Hz. Power use has not been measured.

## Credits and license

`cursor-trail-blaze.slang` is modified from the shader shipped with [kitty](https://github.com/kovidgoyal/kitty), itself a port of a [gist by chardskarth](https://gist.github.com/chardskarth/95874c54e29da6b5a36ab7b50ae2d088).

Written with help from Claude and Qwen but mostly self configured.

GPL-3.0, see [LICENSE](LICENSE).
