-- kiro-layered-loader
-- Kiro Hyprland Caelestia: this file only loads Kiro's defaults, then your own changes.
--
-- Kiro's config is read from the package's read-only copy below, so a package update reaches this
-- session without copying anything into this folder. Your changes go into custom.lua in this folder.
-- KiroTux Hyprland Premium writes appearance.lua here. Kiro's config loads both, custom.lua first.
-- Your hyprland.lua from before the switch is kept in .kiro-before-layered-*/.

local defaults = "/usr/share/kiro/kiro-hyprland-caelestia/kiro-hyprland-caelestia/hyprland.lua"

local entry = io.open(defaults)
if entry then
  entry:close()
  dofile(defaults)
else
  -- The package's copy is gone (files deleted by hand, a broken disk): use the copy the session
  -- wrapper keeps in this folder, so the session still has its keys, and say so.
  local text = "Kiro: " .. defaults .. " is missing, so an older copy was loaded."
    .. " Reinstall kiro-hyprland-caelestia to fix it."
  print(text)
  pcall(hl.notification.create, { text = text, timeout = 20000 })
  dofile(os.getenv("HOME") .. "/.config/kiro-hyprland-caelestia/.kiro-fallback.lua")
end

-- Kiro's config has loaded appearance.lua by now, so this changes nothing: KiroTux Hyprland Premium
-- looks for this line to know that its settings are read.
pcall(require, "appearance")
