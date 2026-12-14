#!/usr/bin/env bash
set -euo pipefail
target="${1:-$HOME/Pictures/walls}"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL https://github.com/goon/walls/archive/refs/heads/main.tar.gz | tar xz -C "$tmp"
mkdir -p "$target"
cp -n "$tmp"/walls-main/wallpapers/* "$target"/ 2>/dev/null || true
echo "Wallpapers installed to $target (existing files kept)."
