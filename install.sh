#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "==> GNOME Shell version check"
gnome-shell --version

echo "==> Backing up current dconf to ~/gnome-dconf-backup-$(date +%F).dconf"
dconf dump /org/gnome/ > "$HOME/gnome-dconf-backup-$(date +%F).dconf"

echo "==> Restoring GNOME settings..."
dconf load /org/gnome/ < settings/gnome-full.dconf

echo "==> Installing themes (Colloid-Dark)..."
mkdir -p "$HOME/.themes"
cp -r themes/* "$HOME/.themes/"

echo "==> Installing cursor theme (Bibata-Modern-Ice)..."
mkdir -p "$HOME/.icons"
cp -r icons/* "$HOME/.icons/"

echo "==> Installing GNOME Shell extensions..."
mkdir -p "$HOME/.local/share/gnome-shell/extensions"
cp -r extensions/* "$HOME/.local/share/gnome-shell/extensions/"

echo "==> Installing burn-my-windows profile..."
mkdir -p "$HOME/.config/burn-my-windows/profiles"
cp settings/burn-my-windows.profile.conf "$HOME/.config/burn-my-windows/profiles/"

echo "==> Enabling extensions..."
while read -r ext; do
  [ -z "$ext" ] && continue
  if [ -d "$HOME/.local/share/gnome-shell/extensions/$ext" ]; then
    gnome-extensions enable "$ext" 2>/dev/null || true
    echo "    enabled: $ext"
  fi
done < settings/enabled-extensions.txt

echo ""
echo "==> Done! Log out and back in (or restart GNOME Shell: Alt+F2 -> r) to apply."
echo "    Your previous settings are saved in ~/gnome-dconf-backup-*.dconf"
