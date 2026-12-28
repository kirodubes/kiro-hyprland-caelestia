# Changelog

## 2026.12.28

### New Bluetooth headsets are remembered

- **What Changed:** a headset you pair is still known after a restart. Until now it paired, but its key was not saved. Existing users get this with
  the update, at their next login.
- **Technical Details:** without a Bluetooth agent the adapter is not pairable, and BlueZ then pairs without storing the key (`Bonded: no`). Caelestia has
  no agent, so the session keeps `bluetoothctl --agent NoInputNoOutput` running. A single `bluetoothctl pairable on` at login is not enough: it is lost when
  the adapter is plugged in again. Tested on riker with a Bose QC35 II.
- **Files Modified:** `hyprland.lua`, `CHANGELOG.md`

### Updates now reach people who already use this edition

- **What Changed:** a new key or a fix in Kiro's Hyprland config reaches existing users with the package update, at their next login.
  Until now it reached new installs only. Own changes go in the new `custom.lua`, which updates never touch.
- **Technical Details:** same as `kiro-hyprland-dms` 26.12-07: the user's `hyprland.lua` is a short loader that reads the package's copy in
  `/usr/share/kiro/kiro-hyprland-caelestia/`, then `custom.lua`, then `appearance.lua`. The session wrapper swaps it in at login only when the
  user's file matches a version Kiro shipped, with a backup in `.kiro-before-layered-<date>/`; an edited file or a link stays, with a note.
  Caelestia's own `shell.json` and `cli.json` are not part of this.
- **Files Modified:** `usr/bin/kiro-hyprland-caelestia-session`, `usr/share/kiro-hyprland-caelestia/loader.lua`, `hyprland.lua`, `custom.lua`,
  `README.md`, `CLAUDE.md`, `CHANGELOG.md`; recipe `PKGBUILD`

## 2026.12.26

### Super + Ctrl + Shift + V: Virtual Machine Tweak Tool

- **What Changed:** Super + Ctrl + Shift + V opens the Virtual Machine Tweak Tool (Erik), next to G for the Gaming Tweak Tool, the same key on every Kiro
  desktop. With Virtual Machine Tweak Tool Premium installed it opens Premium.
- **Technical Details:** the key was free here. New users get it; existing users keep their own configuration.
- **Files Modified:** `hyprland.lua`, `keybindings.txt`, `CHANGELOG.md`

## 2026.12.21

### What Changed
- **Super+Ctrl+Space opens the Variety wallpaper selector**, the same key as on ohmychadwm, every X11 TWM
  and the full desktops (Erik: "should be on all wayland"). Alt+W no longer opens it: Super+Ctrl+Space is the
  only selector key now. Ctrl+Alt+W (fastfetch-tweak-tool) is unchanged.
- Caelestia had no Variety selector key yet. Super+Ctrl+Space was "Swap with master"; that key is gone, not moved (Erik).

### Files Modified
- `etc/skel/.config/kiro-hyprland-caelestia/hyprland.lua`
- `etc/skel/.config/kiro-hyprland-caelestia/keybindings.txt`

## 2026.12.20

### What Changed
- **Super+Ctrl+Shift+G opens the Gaming Tweak Tool.** The key runs `gaming-tweak-tool`; when the paid Premium is installed the same command opens Premium. It sits next to Super+Ctrl+S (kiro-keybindings) and is listed in the keybindings cheatsheet.

### Technical Details
- Added in the same syntax as the existing `kiro-keybindings` (Super+Ctrl+S) binding, directly after it; no existing Super+Ctrl+Shift+G binding was present. Cheatsheet line: `super + ctrl + shift + g  gaming-tweak-tool (Steam, GameMode, game tweaks)`.

### Files Modified
- `etc/skel/.config/kiro-hyprland-caelestia/hyprland.lua`, `etc/skel/.config/kiro-hyprland-caelestia/keybindings.txt`

## 2026.12.08

### What Changed
- **Config folder created at login** when it is missing (a desktop installed after the user was made never got it from skel), through kiro-seed-config from kiro-system-files.
- **No Variety settings window at login**: Variety starts once, from the autostart folder.
- Super+Shift+D opens the app launcher too.

### Technical Details
- Promoted from the testing twin kiro-hyprland-caelestia-nemesis (51aefdb): its tested files copied in, not merged, so the twin's docs and package name stay there.
- Tested on the twin on picard and riker (logins as new and existing users, break test, ATT install test 2026-12-08).

### Files Modified
- `etc/skel/.config/kiro-hyprland-caelestia/hyprland.lua`
- `etc/skel/.config/kiro-hyprland-caelestia/keybindings.txt`
- `usr/bin/kiro-hyprland-caelestia-session`

## 2026.12.02

### What Changed
- **mako works again in the other editions on a machine with Caelestia installed.** The `mako.service` drop-in that
  keeps mako out of this edition used `pgrep -f` with a plain pattern, and that pattern also matched the drop-in's own
  `sh -c` line. The condition was therefore always true: mako was refused in every session of that user, including the
  waybar editions that need it.

### Technical Details
- `pgrep -f "[k]iro-hyprland-caelestia/hyprland[.]lua"`: the brackets keep the regex from matching its own text. No
  backslash, since systemd parses escapes in Exec lines. Proven from a script file (plain pattern: exit 1 without
  Hyprland; bracket pattern: 0 without, 1 with a process carrying the config path) and on riker in Hyprland DMS + Niri
  DMS sessions with the same pattern for kiro-hyprland-dms.

### Files Modified
- `usr/lib/systemd/user/mako.service.d/kiro-hyprland-caelestia.conf`

## 2026.11.13

### What Changed
- Caelestia's own icon setting (`cli.json` `iconTheme`) follows the new KiroTux default, Surfn Kiro. New users
  only (skel).

### Technical Details
- `tests/live-check.sh` now expects `'Surfn-Kiro'` from gsettings, the kiro-wayland-dotfiles default.

### Files Modified
- `etc/skel/.config/caelestia/cli.json`, `tests/live-check.sh`, `CHANGELOG.md`

## 2026.11.09

### What Changed
- `tests/live-check.sh`: one script for a test round on a VM or real box (run it in the logged-in session, `--active`
  also changes the wallpaper once). It checks every place an earlier Kiro Wayland edition broke: mako taking the
  notifications, a Variety window at login, logout doing nothing, `QS_CONFIG_PATH` leaking, lock or suspend on
  idle, an invalid session entry, the GTK theme reset by a wallpaper change, `quickshell-git` coming back, shortcuts
  the shell never registered, duplicate binds, QML errors. First QEMU run: 77 PASS, 3 WARN, 2 FAIL (archlinux-logout
  and the premium app not rebuilt yet).
- Initial config package for the **Kiro Hyprland (Caelestia) edition**, the shell for the coming KiroTux Hyprland
  Caelestia ISO. Kiro's own Hyprland Lua config (taken from kiro-hyprland-noctalia, same keys and look) with the
  Caelestia shell from caelestia-dots instead of noctalia.
- First login: the Kiro wallpaper, and Caelestia's dynamic scheme so the bar, launcher, GTK apps and terminals take
  their colours from the wallpaper (dark mode kept).
- Kiro defaults for the shell: alacritty, pavucontrol, VLC and Thunar as its apps; screen off after 15 minutes and
  no lock on idle (Caelestia's own default locks after 3 minutes and suspends after 10); the wallpaper picker lists
  `/usr/share/backgrounds/kiro`.
- New keys: `SUPER + N` notifications sidebar, `SUPER + ALT + V` clipboard history, `SUPER + CTRL + ALT + R`
  restart Caelestia. `SUPER + SHIFT + W` picks a random Kiro wallpaper (Caelestia has no call that opens its picker;
  type `>wallpaper` in the launcher).

### Technical Details
- Shell actions go through Hyprland global shortcuts, `hl.dsp.global("caelestia:<name>")` (launcher, dashboard,
  nexus, lock, sidebar, mediaToggle/Next/Prev, brightnessUp/Down), as upstream's own `keybinds.lua` does. Wallpaper,
  scheme, clipboard and restart use the `caelestia` CLI.
- Caelestia brings no polkit agent: `polkit-gnome` is started at login. `cliphist` watchers are started for
  `caelestia clipboard`.
- Variety autostarts (as on impasto) and its `set_wallpaper_kiro` (kiro-variety-config) hands each wallpaper to
  `caelestia wallpaper -N -f`. Check on the first boot that no Variety window opens at login (it did on kiro-hyprland).
- `~/.config/caelestia/cli.json`: `enableHypr` off (the Kirotux premium app owns Hyprland colours through
  `appearance.lua`), Qt off (Kiro uses Kvantum), Chromium policies off (writes to `/etc`), app themes for programs
  Kiro doesn't ship off; `iconTheme` = Surfn, or the CLI would set Papirus.
- `cli.json` `postHook` = `scripts/import-gsettings.sh`: every scheme apply (each wallpaper change) rewrites dconf's
  `gtk-theme` (always `adw-gtk3-dark`) and `icon-theme`; the hook puts back what gtk-3.0/4.0 `settings.ini` say, so
  a theme, icon set or Light mode picked in the premium Look page survives the next wallpaper.
- `SUPER + SHIFT + W`: `wallpaper -N -n -r` (`-n`: no size filter, which would skip pictures smaller than 0.8 of the
  largest screen).
- `wallpaper -N` everywhere: without it the CLI switches light/dark from the picture.
- mako drop-in with an `ExecCondition` on this session (impasto pattern): mako's D-Bus activation would otherwise
  take `org.freedesktop.Notifications` before Caelestia is up.
- Depends on `caelestia-shell`, `caelestia-cli` (AUR, carried in KIRO-PKG-BUILD-3PARTY → nemesis_repo) and
  `quickshell` from extra (caelestia-shell 2.5.0's pinned quickshell commit is inside the 0.3.2 tag).

### Files Modified
- `tests/live-check.sh` (not packaged: the PKGBUILD copies only `etc/` and `usr/`)
- New repo: `etc/skel/.config/kiro-hyprland-caelestia/` (hyprland.lua, keybindings.txt, bg/, scripts/),
  `etc/skel/.config/caelestia/{shell,cli}.json`, `usr/bin/kiro-hyprland-caelestia-{session,hide-upstream-session}`,
  `usr/share/wayland-sessions/kiro-hyprland-caelestia.desktop`, `usr/share/libalpm/hooks/`,
  `usr/lib/systemd/user/mako.service.d/kiro-hyprland-caelestia.conf`, README.md, CLAUDE.md, CHANGELOG.md, up.sh,
  setup.sh, kiro.jpg, .gitignore
