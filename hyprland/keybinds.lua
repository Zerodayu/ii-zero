-- settings app (end4-pC)
hl.bind("SUPER + escape", hl.dsp.global("quickshell:settingsToggle"), { description = "Toggle settings" })

-- tmux launch
hl.bind("SUPER + ALT + Return", hl.dsp.exec_cmd("kitty -e tmux new-session -A -s 0"), { description = "App: Tmux" })
hl.bind("SUPER + ALT + t", hl.dsp.exec_cmd("kitty -e tmux new-session -A -s 0"), { description = "App: Tmux" })

-- QR code scanner
hl.bind(
	"SUPER + SHIFT + Q",
	hl.dsp.global("quickshell:regionQr"),
	{ description = "Utilities: QR code scan >> clipboard" }
)

-- toggle window transparency
hl.bind(
	"SUPER + Backspace",
	hl.dsp.window.set_prop({ prop = "opaque", value = "toggle" }),
	{ description = "Window: Toggle transparency" }
)

-- Send to workspace: SUPER + SHIFT + number
for i = 1, 10 do
	hl.bind("SUPER + SHIFT + " .. (i % 10), function()
		hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
	end, { description = "Window: Send to workspace " .. i })
end
-- keypad numbers
for i = 1, 10 do
	local numpadkey = { 87, 88, 89, 83, 84, 85, 79, 80, 81, 90 }
	hl.bind("SUPER + SHIFT + code:" .. numpadkey[i], function()
		hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
	end)
end

-- HACK: Lua has no catchall, so interrupt every Super combo before Super release reopens overview
do
	local function interrupt()
		hl.dispatch(hl.dsp.global("quickshell:searchToggleReleaseInterrupt"))
	end

	-- NOTE: 133/134 = Super_L/Super_R; keep bare Super tap working
	for code = 9, 255 do
		if code ~= 133 and code ~= 134 then
			hl.bind("SUPER + code:" .. code, interrupt, { ignore_mods = true, non_consuming = true })
		end
	end

	-- NOTE: plain SUPER interrupt misses mouse/scroll combos with extra modifiers
	for _, mod in ipairs({
		"SUPER",
		"SHIFT + SUPER",
		"ALT + SUPER",
		"CTRL + SUPER",
		"SHIFT + ALT + SUPER",
		"CTRL + SHIFT + SUPER",
		"CTRL + ALT + SUPER",
		"CTRL + SHIFT + ALT + SUPER",
	}) do
		for _, mouse in ipairs({
			"mouse:272", "mouse:273", "mouse:274", "mouse:275", "mouse:276", "mouse:277",
			"mouse_up", "mouse_down",
		}) do
			hl.bind(mod .. " + " .. mouse, interrupt, { non_consuming = true })
		end
	end
end
