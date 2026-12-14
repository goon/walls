#!/usr/bin/env bash
# Regenerate .gallery/ thumbnails and the README grid. Idempotent: rerunning
# with no new wallpapers produces no diff (thumbs are content-addressed).
set -euo pipefail
cd "$(dirname "$0")/.."
conv="$(command -v magick || command -v convert)"
[ -n "$conv" ] || { echo "imagemagick not found (nix shell nixpkgs#imagemagick)" >&2; exit 1; }
mkdir -p .gallery
shopt -s nullglob nocaseglob
files=(wallpapers/*.jpg wallpapers/*.jpeg wallpapers/*.png wallpapers/*.webp)
IFS=$'\n' files=($(printf '%s\n' "${files[@]}" | sort -f))
unset IFS
{
  echo '# walls'
  echo
  echo 'My wallpaper collection.'
  echo
  echo '## Installation'
  echo
  echo 'Download to `~/Pictures/walls`:'
  echo
  echo '```bash'
  echo 'curl -fsSL https://raw.githubusercontent.com/goon/walls/main/install.sh | bash'
  echo '```'
  echo
  echo 'For a different folder:'
  echo
  echo '```bash'
  echo 'curl -fsSL https://raw.githubusercontent.com/goon/walls/main/install.sh | bash -s -- ~/Pictures/Custom'
  echo '```'
  echo
  echo 'For Home Manager, add the flake input:'
  echo
  echo '```nix'
  echo 'walls.url = "github:goon/walls";'
  echo '```'
  echo
  echo 'Import the module and turn it on (`inputs` needs to be in scope):'
  echo
  echo '```nix'
  echo '{ ... }: {'
  echo '  imports = [ inputs.walls.homeManagerModules.default ];'
  echo '  walls.enable = true;'
  echo '  # walls.directory = "${config.home.homeDirectory}/Pictures/walls"; # default'
  echo '}'
  echo '```'
  echo
  echo 'Originals stay untouched in the Nix store; existing files in the target folder are kept by `install.sh`.'
  echo
  echo '## Gallery'
  echo
  echo '<table>'
  col=0
  for f in "${files[@]}"; do
    h="$(sha256sum "$f" | cut -c1-16)"
    [ -f ".gallery/$h.jpg" ] || "$conv" "$f" -resize '480x201^' -gravity center -extent 480x201 -quality 80 ".gallery/$h.jpg"
    name="$(basename "$f")"
    [ $((col % 3)) -eq 0 ] && echo '<tr>'
    printf '<td><a href="%s"><img src=".gallery/%s.jpg" alt="%s" width="480"></a></td>' "${f// /%20}" "$h" "$name"
    col=$((col + 1))
    if [ $((col % 3)) -eq 0 ]; then echo '</tr>'; fi
  done
  [ $((col % 3)) -ne 0 ] && echo '</tr>'
  echo '</table>'
} > README.md
