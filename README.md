# kitty-snow

Falling snow and a theme-coloured blaze cursor trail for kitty because claude looked good in it.

![demo](demo.gif)

## Features

- Three layers of snow, drawn only over dark areas
- Mouse swirl: flakes spiral around your pointer
- Blaze cursor trail
- Colours follow the kitty theme (tested with DankMaterialShell)
- Pauses when kitty is unfocused or idle

## Requirements

- kitty 0.49 or newer (tested on 0.51.1)

## Install

```sh
mkdir -p ~/.config/kitty/shaders
cp snow.slang snow.pipeline cursor-trail-blaze.slang ~/.config/kitty/shaders/
printf '\ncustom_shaders snow\ncursor_trail 1\n' >> ~/.config/kitty/kitty.conf
```

Restart kitty.

## Tested on

Ubuntu 26.04.1, niri 26.04, Intel Core Ultra 5 125U (integrated graphics), 1920x1200 at 60 Hz. Power use has not been measured.

## Credits and license

`cursor-trail-blaze.slang` is modified from the shader shipped with [kitty](https://github.com/kovidgoyal/kitty), itself a port of a [gist by chardskarth](https://gist.github.com/chardskarth/95874c54e29da6b5a36ab7b50ae2d088).

Written with help from Claude and Qwen but mostly self configured.

GPL-3.0, see [LICENSE](LICENSE).
