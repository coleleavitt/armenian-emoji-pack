#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
font_dir="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/armenian-emoji"

mkdir -p "$font_dir"
install -m 0644 "$repo_root/font/ArmenianEmojiPack.ttf" "$font_dir/ArmenianEmojiPack.ttf"
fc-cache -fv "$font_dir"

cat <<'MSG'
Installed ArmenianEmojiPack.ttf.

Next steps:
  1. Add config/kitty-symbol-map.conf to ~/.config/kitty/kitty.conf.
  2. Optionally merge config/fontconfig-armenian-emoji.conf into ~/.config/fontconfig/fonts.conf.
  3. Restart Kitty so its font atlas reloads.
MSG
