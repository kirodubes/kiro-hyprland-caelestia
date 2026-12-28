-- Your own Hyprland settings. Kiro never overwrites this file.
--
-- It is read after Kiro's defaults, so what you set here wins. KiroTux Hyprland Premium, if you use it,
-- is read after this file. Remove the "-- " in front of an example to use it, save, then press
-- SUPER + SHIFT + R to reload.
--
-- All of Kiro's defaults, to look things up (do not edit, updates replace it):
--   /usr/share/kiro/kiro-hyprland-caelestia/kiro-hyprland-caelestia/hyprland.lua

-- A new key:
-- hl.bind("SUPER + CTRL + Y", hl.dsp.exec_cmd("alacritty"), { description = "Terminal" })

-- Another program on a key Kiro already uses: free the key first, or both programs start.
-- hl.unbind("SUPER + SHIFT + Return")
-- hl.bind("SUPER + SHIFT + Return", hl.dsp.exec_cmd("nautilus"), { description = "File manager" })

-- Space between windows and to the edge of the screen:
-- hl.config({ general = { gaps_in = 5, gaps_out = 12 } })

-- A screen (names: hyprctl monitors):
-- hl.monitor({ output = "DP-1", mode = "2560x1440@144", position = "0x0", scale = 1 })

-- Start a program at login:
-- hl.on("hyprland.start", function() hl.exec_cmd("firefox") end)
