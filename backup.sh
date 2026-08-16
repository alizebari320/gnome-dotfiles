#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
echo "==> Backing up GNOME UI setup into $(pwd)"

echo "==> Dumping dconf settings (scrubbing personal data)..."
dconf dump /org/gnome/ | awk '
BEGIN { skip=0 }
/^\[/ { skip = ($0 ~ /filechooser/) || ($0 ~ /gsconnect/); if (!skip) print; next }
!skip && /^[[:space:]]*$/ { print; next }
!skip {
  if ($0 ~ /night-light-last-coordinates/) { print "night-light-last-coordinates=(0, 0)"; next }
  if ($0 ~ /^(picture-uri|picture-uri-dark)=/) { split($0, a, "="); print a[1] "='"'"''"'"'"; next }
  if ($0 ~ /active-profile=/) { print "active-profile='"'"''"'"'"; next }
  if ($0 ~ /backgrounds-folder-path=/) { print "backgrounds-folder-path='"'"''"'"'"; next }
  if ($0 ~ /^locations=/) { print "locations=@av []"; next }
  print
}' > settings/gnome-full.dconf

echo "==> Syncing enabled-extensions list..."
gnome-extensions list --enabled > settings/enabled-extensions.txt 2>/dev/null || true

echo "==> Copying extensions, themes, cursor and burn-my-windows profile..."
rm -rf extensions/* themes/* icons/*
cp -r ~/.local/share/gnome-shell/extensions/* extensions/
cp -r ~/.themes/Colloid-Dark ~/.themes/Colloid-Dark-hdpi ~/.themes/Colloid-Dark-xhdpi themes/ 2>/dev/null || true
cp -r ~/.icons/Bibata-Modern-Ice icons/ 2>/dev/null || true
cp ~/.config/burn-my-windows/profiles/*.conf settings/burn-my-windows.profile.conf 2>/dev/null || true

echo "==> Done. Review changes with git diff, then commit:"
echo "    git add -A && git commit -m \"backup: refresh GNOME setup\" && git push"
