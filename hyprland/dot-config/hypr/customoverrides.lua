-- custom changes to omarchy defaults

-- unbinds/binds
-- unbind = SUPER SHIFT ALT, B -- unbind Browser (private), exec, omarchy-launch-browser --private
hl.unbind("SUPER + SHIFT + ALT + B")
-- unbind = SUPER SHIFT, M -- unbind Music, exec, omarchy-launch-or-focus spotify
hl.unbind("SUPER + SHIFT + M")
-- unbind = SUPER SHIFT, W -- unbind Typora, exec, uwsm-app -- typora --enable-wayland-ime
hl.unbind("SUPER + SHIFT + W")
-- unbind = SUPER SHIFT, A -- unbind ChatGPT, exec, omarchy-launch-webapp "https://chatgpt.com"
hl.unbind("SUPER + SHIFT + A")
-- unbind = SUPER SHIFT ALT, A -- unbind  Grok, exec, omarchy-launch-webapp "https://grok.com"
hl.unbind("SUPER + SHIFT + ALT + A")
-- unbind = SUPER SHIFT, C -- unbind Calendar, exec, omarchy-launch-webapp "https://app.hey.com/calendar/weeks/"
hl.unbind("SUPER + SHIFT + C")
-- unbind = SUPER SHIFT, E -- unbind Email, exec, omarchy-launch-webapp "https://app.hey.com"
hl.unbind("SUPER + SHIFT + E")
-- unbind = SUPER SHIFT ALT, G -- unbind WhatsApp, exec, omarchy-launch-or-focus-webapp WhatsApp "https://web.whatsapp.com/"
hl.unbind("SUPER + SHIFT + ALT + G")
-- unbind = SUPER SHIFT, P -- unbind Google Photos, exec, omarchy-launch-or-focus-webapp "Google Photos" "https://photos.google.com/"
hl.unbind("SUPER + SHIFT + P")
-- unbind = SUPER SHIFT, X -- unbind X, exec, omarchy-launch-webapp "https://x.com/"
hl.unbind("SUPER + SHIFT + X")
-- unbind = SUPER SHIFT ALT, X  -- unbind X Post, exec, omarchy-launch-webapp "https://x.com/compose/post"
hl.unbind("SUPER + SHIFT + ALT + X")

-- unbind = SUPER, Q
hl.unbind("SUPER + Q")
-- bindd = SUPER, Q, Close window, killactive,
o.bind("SUPER + Q", "Close window", hl.dsp.window.close())

-- unbind = SUPER, S -- unbind scratchpad
hl.unbind("SUPER + S")
-- bindd = SUPER, S, Toggle window split, togglesplit, -- dwindle
o.bind("SUPER + S", "Toggle window split", hl.dsp.layout("togglesplit"))

-- unbind = SUPER, H
hl.unbind("SUPER + H")
-- unbind = SUPER, J
hl.unbind("SUPER + J")
-- unbind = SUPER, K
hl.unbind("SUPER + K")
-- unbind = SUPER, L
hl.unbind("SUPER + L")
-- bindd = SUPER, H, Move window focus left, movefocus, l
-- bindd = SUPER, L, Move window focus right, movefocus, r
-- bindd = SUPER, K, Move window focus up, movefocus, u
-- bindd = SUPER, J, Move window focus down, movefocus, d
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))

-- unbind = SUPER SHIFT, H
hl.unbind("SUPER +SHIFT + H")
-- unbind = SUPER SHIFT, J
hl.unbind("SUPER +SHIFT + J")
-- unbind = SUPER SHIFT, K
hl.unbind("SUPER +SHIFT + K")
-- unbind = SUPER SHIFT, L
hl.unbind("SUPER +SHIFT + L")
-- bindd = SUPER SHIFT, H, Swap window to the left, swapwindow, l
-- bindd = SUPER SHIFT, L, Swap window to the right, swapwindow, r
-- bindd = SUPER SHIFT, K, Swap window up, swapwindow, u
-- bindd = SUPER SHIFT, J, Swap window down, swapwindow, d
o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- unbind = SUPER SHIFT, SLASH
hl.unbind("SUPER + SHIFT + SLASH")
-- bindd = SUPER SHIFT, SLASH, Show key bindings, exec, omarchy-menu-keybindings
o.bind("SUPER + SHIFT + SLASH", "Keybindings", "omarchy-menu-keybindings")

-- Alt-tab switches window
hl.unbind("SUPER + TAB")
o.bind("SUPER + TAB", "Focus on next monitor", hl.dsp.focus({ monitor = "+1" }))

--swaps alt and windows key and swaps capslock with esc
-- input {
--         kb_options = altwin:swap_alt_win, caps:swapescape
-- }
hl.config({
	input = {
		kb_options = "altwin:swap_alt_win, caps:swapescape",
	},
})

-- decoration {
--     -- Use round window corners
--      rounding = 0
-- }

-- windowrule {
--         name = ghosty-settings
--         match:class = com.mitchellh.ghostty
--
--         border_size = 1
--         border_color = rgb(488385)
--     }
hl.window_rule({
	name = "ghostty-settings",
	match = {
		class = "foot",
	},
	border_size = 1,
	-- border_color = "rgb(488385)"
	border_color = "rgb(488385)",
})

o.window("^Main$", {
	float = true,
	center = true,
})

-- Java/XWayland repositions its own windows a few ms after they open, which
-- undoes the rule's center above. Re-center once Java has finished moving it.
hl.on("window.open", function(window)
	if not (window and window.class == "Main") then return end
	local target = "address:" .. window.address
	hl.timer(function()
		hl.dispatch(hl.dsp.window.center({ window = target }))
	end, { timeout = 100, type = "oneshot" })
end)
