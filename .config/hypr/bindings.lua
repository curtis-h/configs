-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Pop windows out at 1400x1401 with a layout-preserving placeholder
-- (see ~/.local/bin/omarchy-pop-ph).
hl.unbind("SUPER + O")
o.bind("SUPER + O", "Pop window out (float & pin)", "omarchy-pop-ph 1400 1401")

-- Jump straight to the popped-out window (it carries the "pop" tag; arrow-key
-- directional focus only walks the tiled layout, so it never reaches it).
-- Was: SUPER + SHIFT + O launched Obsidian.
o.rebind("SUPER + SHIFT + O", "Focus on popped-out window", hl.dsp.focus({ window = "tag:pop" }))

-- Save the current window layout (class, args, workspace) so it can be
-- restored after shutdown/reboot by the post-boot hook.
o.bind("SUPER + SHIFT + R", "Save window layout", "hypr-window-snapshot --save")

-- Grouped-window focus nav was on SUPER+CTRL+LEFT/RIGHT; relocate it to
-- SUPER+CTRL+SHIFT+LEFT/RIGHT so the plain SUPER+CTRL+arrows can be used for
-- move-tile below. Unbind first, then rebind (required when overriding a default).
hl.unbind("SUPER + CTRL + LEFT")
hl.unbind("SUPER + CTRL + RIGHT")
o.bind("SUPER + CTRL + SHIFT + LEFT", "Move grouped window focus left", hl.dsp.group.prev())
o.bind("SUPER + CTRL + SHIFT + RIGHT", "Move grouped window focus right", hl.dsp.group.next())

-- Move a tiled window in a direction so it re-tiles next to its neighbour
-- (rebalances the dwindle tree). Uses Hyprland's native `movewindow` dispatcher.
o.bind("SUPER + CTRL + UP", "Move window up", hl.dsp.window.move({ direction = "u" }))
o.bind("SUPER + CTRL + DOWN", "Move window down", hl.dsp.window.move({ direction = "d" }))
o.bind("SUPER + CTRL + LEFT", "Move window left", hl.dsp.window.move({ direction = "l" }))
o.bind("SUPER + CTRL + RIGHT", "Move window right", hl.dsp.window.move({ direction = "r" }))

