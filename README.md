# Armenian Emoji Pack

A small COLR/CPAL color font with custom Armenian-themed prompt emoji.

![Armenian Emoji Pack preview](assets/preview.png)

## Included glyphs

| Codepoint | Prompt glyph | Custom art |
| --- | --- | --- |
| `U+1FAB7` | `🪷` | white peony |
| `U+1FABB` | `🪻` | forget-me-not |
| `U+1FAD2` | `🫒` | pomegranate |
| `U+26EA` | `⛪` | Armenian church |
| `U+1FAA6` | `🪦` | khachkar |
| `U+1FA88` | `🪈` | duduk |
| `U+1F5E1` | `🗡` | kindjal |
| `U+1FAD4` | `🫔` | dolma |

The font also includes private-use aliases `U+E0C4` through `U+E0CB` for terminals that prefer explicit symbol-map carriers.

## Install

```bash
./scripts/install.sh
```

Then add the Kitty symbol-map lines from `config/kitty-symbol-map.conf` to your `kitty.conf`, or include the file from your Kitty config.

Restart Kitty after installing or rebuilding the font. Kitty caches the font atlas inside the running process, so a shell reload is not enough for changed glyph art.

## Starship prompt

`config/starship-clocks` prints the prompt segment used with Starship:

```text
MSK 08:36 🪷🪻 Ангелина👸🏻🫒🍑🇦🇲⛪🪦🪈🗡🫔
```

Use the Starship snippets in `config/starship.toml` as a reference.

## Rebuild

Install `uv`, then run:

```bash
./scripts/build-font.sh
```

The script uses `uvx --from nanoemoji nanoemoji` and the SVG sources under `svg/`.
