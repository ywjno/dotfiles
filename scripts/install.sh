#!/usr/bin/env bash
set -euo pipefail

REPO="${DOTFILES_REPO:-ywjno/dotfiles}"
REF="${DOTFILES_REF:-master}"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${REF}"
TS="$(date +%Y%m%d%H%M%S)"

FILES=(
  ".gitconfig"
  ".config/lazygit/config.yml"
  ".config/mise/config.toml"
  ".config/sheldon/plugins.toml"
)

backup_file() {
  local target="$1"
  local backup="$target.prefile"

  if [ -e "$backup" ]; then
    mv "$backup" "$backup.$TS"
  fi
  if [ -f "$target" ]; then
    cp -f "$target" "$backup"
  fi
}

download_file() {
  local url="$1"
  local dest="$2"

  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$url" -o "$dest"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$dest" "$url"
  else
    echo "Error: neither curl nor wget is installed." >&2
    exit 1
  fi
}

for file in "${FILES[@]}"; do
  target="$HOME/$file"
  mkdir -p "$(dirname "$target")"
  backup_file "$target"
  download_file "$BASE_URL/$file" "$target"
  echo "Downloaded $file"
done

echo "Downloaded dotfiles from ${REPO}@${REF} to \$HOME (backups use .prefile and .$TS)."
