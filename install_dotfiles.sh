#!/bin/bash

set -Eeuo pipefail

# Find the dotfiles repository automatically
DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"

# Backup location
BACKUP_DIR="$HOME/.local/share/dotfiles-backups/$(date +%Y%m%d-%H%M%S)"

# Configuration directories to link
CONFIGS=(
  hypr
  waybar
  rofi
  kitty
  dunst
  zathura
  fish/.config/fish
)

# Files in the home directory to link
HOME_FILES=(
  .bashrc
)

backup_existing() {
  local target="$1"

  mkdir -p "$BACKUP_DIR"

  local backup_path="$BACKUP_DIR$target"

  mkdir -p "$(dirname "$backup_path")"

  mv -- "$target" "$backup_path"

  echo "Backed up: $target"
}

create_link() {
  local source="$1"
  local target="$2"

  if [[ ! -e "$source" ]]; then
    echo "ERROR: Source does not exist: $source" >&2
    return 1
  fi

  # Already linked correctly
  if [[ -L "$target" ]] &&
    [[ "$(readlink -f "$target")" == "$(readlink -f "$source")" ]]; then
    echo "Already linked: $target"
    return 0
  fi

  # Preserve existing files, directories and incorrect symlinks
  if [[ -e "$target" || -L "$target" ]]; then
    backup_existing "$target"
  fi

  mkdir -p "$(dirname "$target")"

  ln -s -- "$source" "$target"

  echo "Linked: $target -> $source"
}

echo "================================"
echo "       Dotfiles Installer"
echo "================================"
echo
echo "Repository: $DOTFILES_DIR"
echo

# Install configuration directories
for folder in "${CONFIGS[@]}"; do
  source="$DOTFILES_DIR/$folder"
  target="$CONFIG_DIR/$(basename "$folder")"

  create_link "$source" "$target"

  # Preserve Fish universal variables from the previous configuration
  if [[ "$folder" == "fish/.config/fish" ]]; then
    saved_variables="$BACKUP_DIR$target/fish_variables"

    if [[ -f "$saved_variables" ]]; then
      cp -p -- "$saved_variables" "$target/fish_variables"
      echo "Preserved Fish universal variables."
    fi
  fi
done

# Install home directory files
for file in "${HOME_FILES[@]}"; do
  source="$DOTFILES_DIR/$file"
  target="$HOME/$file"

  create_link "$source" "$target"
done

# Reload Hyprland if it is running
if command -v hyprctl >/dev/null 2>&1; then
  if hyprctl reload >/dev/null 2>&1; then
    echo
    echo "Hyprland reloaded."
  fi
fi

echo
echo "================================"
echo "    Installation complete!"
echo "================================"
