#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="$repo_root/.build/nanoemoji"
svg_dir="$build_dir/svg"

rm -rf "$build_dir"
mkdir -p "$svg_dir" "$repo_root/font"

cp "$repo_root/svg/kindjal-emoji.svg" "$svg_dir/emoji_u1f5e1.svg"
cp "$repo_root/svg/duduk-emoji.svg" "$svg_dir/emoji_u1fa88.svg"
cp "$repo_root/svg/khachkar-emoji.svg" "$svg_dir/emoji_u1faa6.svg"
cp "$repo_root/svg/white-peony-emoji.svg" "$svg_dir/emoji_u1fab7.svg"
cp "$repo_root/svg/forget-me-not-emoji.svg" "$svg_dir/emoji_u1fabb.svg"
cp "$repo_root/svg/pomegranate-emoji.svg" "$svg_dir/emoji_u1fad2.svg"
cp "$repo_root/svg/dolma-emoji.svg" "$svg_dir/emoji_u1fad4.svg"
cp "$repo_root/svg/armenian-church-emoji.svg" "$svg_dir/emoji_u26ea.svg"

cp "$repo_root/svg/pomegranate-emoji.svg" "$svg_dir/emoji_ue0c4.svg"
cp "$repo_root/svg/white-peony-emoji.svg" "$svg_dir/emoji_ue0c5.svg"
cp "$repo_root/svg/armenian-church-emoji.svg" "$svg_dir/emoji_ue0c6.svg"
cp "$repo_root/svg/khachkar-emoji.svg" "$svg_dir/emoji_ue0c7.svg"
cp "$repo_root/svg/duduk-emoji.svg" "$svg_dir/emoji_ue0c8.svg"
cp "$repo_root/svg/kindjal-emoji.svg" "$svg_dir/emoji_ue0c9.svg"
cp "$repo_root/svg/dolma-emoji.svg" "$svg_dir/emoji_ue0ca.svg"
cp "$repo_root/svg/forget-me-not-emoji.svg" "$svg_dir/emoji_ue0cb.svg"

uvx --from nanoemoji nanoemoji \
  --family "Armenian Emoji Pack" \
  --output_file "$repo_root/font/ArmenianEmojiPack.ttf" \
  --color_format glyf_colr_1 \
  --upem 2048 \
  --width 2550 \
  --ascender 1900 \
  --descender -500 \
  "$svg_dir"/*.svg

fc-scan --format 'family=%{family}\ncharset=%{charset}\ncolor=%{color}\n' "$repo_root/font/ArmenianEmojiPack.ttf"
