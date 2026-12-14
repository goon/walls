#!/usr/bin/env bash
# Center-crop/downscale wallpapers to 3440x1440 (21:9). Idempotent: files
# already 3440x1440 JPG are skipped. PNGs convert to JPG (q90).
set -euo pipefail
cd "$(dirname "$0")/.."
conv="$(command -v magick || command -v convert)"
[ -n "$conv" ] || { echo "imagemagick not found (nix shell nixpkgs#imagemagick)" >&2; exit 1; }
shopt -s nullglob nocaseglob
for f in wallpapers/*.jpg wallpapers/*.jpeg wallpapers/*.png wallpapers/*.webp; do
  dim="$("$conv" identify -format '%wx%h' "$f")"
  out="${f%.*}.jpg"
  if [ "$dim" = '3440x1440' ] && [ "$out" = "$f" ]; then
    echo "skip (already 3440x1440): $f"
    continue
  fi
  tmp="$(mktemp --suffix=.jpg)"
  "$conv" "$f" -resize '3440x1440^' -gravity center -extent 3440x1440 -quality 90 "$tmp"
  mv "$tmp" "$out"
  [ "$out" = "$f" ] || rm "$f"
  echo "resized: $f -> $out"
done
