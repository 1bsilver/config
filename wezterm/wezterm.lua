local wezterm = require("wezterm")

wezterm.on("appearance-changed", function(window, pane)
	local dark = window:get_appearance():find("Dark")
	window:set_config_overrides({
		color_scheme = dark and "Catppuccin Mocha" or "Catppuccin Latte",
	})
end)

return {
	font = wezterm.font_with_fallback({
		"Anka/Coder",
		"FiraCode Nerd Font",
		"JetBrainsMono Nerd Font",
	}),
	window_background_opacity = 0.8,
	font_size = 15.0,
	scrollback_lines = 3500,
	bypass_mouse_reporting_modifiers = "SHIFT",
	enable_scroll_bar = true,
	color_scheme = "Catppuccin Mocha", -- or try 'Catppuccin Mocha'
	enable_tab_bar = true,
	hide_tab_bar_if_only_one_tab = true,
	use_fancy_tab_bar = false,
	window_decorations = "RESIZE",
	window_padding = {
		left = 5,
		right = 5,
		top = 5,
		bottom = 5,
	},
	native_macos_fullscreen_mode = true,
	enable_wayland = false,
	default_prog = { "/opt/homebrew/bin/fish", "-l" }, -- Change to zsh if still using
	keys = {
		-- Command + t for new tab
		{ key = "t", mods = "CMD", action = wezterm.action.SpawnTab("DefaultDomain") },
		-- Command + w to close tab
		{ key = "w", mods = "CMD", action = wezterm.action.CloseCurrentTab({ confirm = false }) },
		{
			key = "a",
			mods = "SUPER",
			action = wezterm.action_callback(function(window, pane)
				local selected = pane:get_lines_as_text(pane:get_dimensions().scrollback_rows)
				window:copy_to_clipboard(selected, "Clipboard")
			end),
		},
	},
}
