#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$repo_root/png/128" "$repo_root/png/512" "$repo_root/assets"

for svg in "$repo_root"/svg/*-emoji.svg; do
  name="$(basename "$svg" .svg)"
  rsvg-convert -w 128 -h 128 "$svg" -o "$repo_root/png/128/${name}-128.png"
  rsvg-convert -w 512 -h 512 "$svg" -o "$repo_root/png/512/${name}-512.png"
done

magick \
  "$repo_root/png/128/white-peony-emoji-128.png" \
  "$repo_root/png/128/forget-me-not-emoji-128.png" \
  "$repo_root/png/128/pomegranate-emoji-128.png" \
  "$repo_root/png/128/armenian-church-emoji-128.png" \
  "$repo_root/png/128/khachkar-emoji-128.png" \
  "$repo_root/png/128/duduk-emoji-128.png" \
  "$repo_root/png/128/kindjal-emoji-128.png" \
  "$repo_root/png/128/dolma-emoji-128.png" \
  +append "$repo_root/assets/preview.png"
