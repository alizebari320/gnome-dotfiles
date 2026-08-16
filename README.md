# 🖥️ GNOME Dotfiles — Colloid Dark UI

My personal GNOME Shell setup — a complete, restorable snapshot of my desktop
UI: **themes, cursor, extensions, extension configs, and keybindings**.

> Built on GNOME Shell **50** • Dark mode • Yellow accent

---

## ✨ The Look

- **GTK/Shell theme:** [Colloid-Dark](https://github.com/vinceliuice/Colloid-gtk-theme) (with hdpi/xhdpi variants)
- **Cursor:** Bibata-Modern-Ice
- **Accent color:** yellow (`prefer-dark` color scheme)
- **Blur + rounded windows everywhere** (blur-my-shell, rounded-windows)
- **Animated window open/close effects** (burn-my-windows: *incinerate* on close, *focus* on open)
- **Tinted top panel** (tinted-shell) with a modern clock
- **Coverflow-style Alt-Tab** (CoverflowAltTab) and compiz-style magic-lamp window effects
- **Dock-style taskbar, tray icons, internet speed meter, vitals monitor, caffeine, and more**

## 🧩 Extensions (17 enabled)

| Extension | Purpose |
|---|---|
| `blur-my-shell` | Blurred panels, app folders, dash & overview |
| `rounded-windows` | Rounded window corners |
| `burn-my-windows` | Fire/incinerate window animations |
| `just-perfection` | GNOME UI customization (workspaces, panel, dash) |
| `tinted-shell` | Dark-tinted top panel |
| `modernclock` | Modern clock widget |
| `Vitals` | CPU/RAM/network in the panel |
| `InternetSpeedMeter` | Live network speed |
| `CoverflowAltTab` | Coverflow-style window switcher |
| `caffeine` | Prevent screen sleeping |
| `trayIconsReloaded` | System tray for app icons (Discord, Telegram) |
| `draw-on-gnome` | Draw directly on the desktop (`Alt+D` toggles) |
| `user-theme` | Apply the Colloid-Dark shell theme |
| `apps-menu` / `places-menu` / `launch-new-instance` / `background-logo` | GNOME default shell extensions |

## ⌨️ Custom Keybindings

| Keys | Action |
|---|---|
| `Alt+T` | Open terminal (Ptyxis) |
| `Alt+S` | Flameshot screenshot (Wayland) |
| `F9` / `Shift+F9` / `Ctrl+F9` / `Alt+F9` | Gromit-MPX: toggle / clear / visibility / quit |
| `F8` / `Shift+F8` | Gromit-MPX: undo / redo |
| `Insert` / `Shift+Insert` / `Alt+Insert` | Screenshot UI / screenshot / window screenshot |
| `Alt+D` | Toggle drawing on desktop |

## 📂 Repository Layout

```
gnome-dotfiles/
├── settings/
│   ├── gnome-full.dconf          # full GNOME dconf dump (privacy-scrubbed)
│   ├── enabled-extensions.txt    # currently enabled extensions
│   └── burn-my-windows.profile.conf
├── extensions/                   # extension source code (self-contained restore)
├── themes/                       # Colloid-Dark + hdpi/xhdpi
├── icons/                        # Bibata-Modern-Ice cursor
├── backup.sh                     # re-export your setup after changes
└── install.sh                    # restore everything on a new machine
```

## 🚀 Install (restore on a new machine)

```bash
git clone https://github.com/<your-user>/gnome-dotfiles.git
cd gnome-dotfiles
./install.sh
```

Log out and back in (or restart GNOME Shell with `Alt+F2` → `r`).

Your existing settings are automatically backed up to
`~/gnome-dconf-backup-<date>.dconf` before anything is overwritten.

## 🔄 Backup (after changing your UI)

```bash
./backup.sh
git add -A && git commit -m "backup: refresh GNOME setup" && git push
```

## 🔒 Privacy

This repo contains **UI configuration only**. The backup script scrubs:

- File-chooser last-used paths (`/home/...`)
- GSConnect device certificates, names & IPs
- Location coordinates (night light, weather)
- Wallpaper file paths

No personal files, browser data, or credentials are included.

## 🧰 Prerequisites

- GNOME Shell 50 (tested on Fedora-based systems)
- `dconf` CLI (`dconf-cli` package)
- Extensions are bundled in `extensions/` — no internet needed at install time

---

Made with ❤️ and a stubborn refusal to lose my desktop setup again.
