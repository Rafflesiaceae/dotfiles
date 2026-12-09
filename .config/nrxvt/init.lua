local opt = nrxvt.opt
opt.font = "xft:Consolas:size=11,xft:Fixed:size=11,xft:Nimbus Sans:size 11,xft:Symbola:size 11;xft:Meiryo:size 11"

-- Keep 50,000 lines of scrollback and disable X input methods.
opt.saveLines = 50000
opt.skipXIM = true
opt.scrollTtyTyping = false

-- The Print key writes the terminal contents to a fresh file.
opt["print-pipe"] = [[cat > $(mktemp $HOME/urxvt.XXXXXX)]]

-- Copy and paste CLIPBOARD through native Lua callbacks.
local api = nrxvt.api
api.bind("Control-Shift-C", function(t)
	local text = api.selection(t)
	if text and #text > 0 then
		api.set_selection(t, text, true)
	end
end)
api.bind("Control-Shift-V", function(t)
	api.selection_request(t, true)
end)

-- Send the visible viewport to the same editor helper as the Perl extension.
api.bind("Control-Shift-L", function(t)
	local lines = {}
	for row = api.view_start(t), api.view_start(t) + api.nrow(t) - 1 do
		local text = api.line(t, row)
		lines[#lines + 1] = text:gsub("%s+$", "")
	end

	-- Pass terminal text as an argument so the shell cannot interpret it as code.
	api.spawn({
		"/bin/sh",
		"-c",
		'exec edit-from-base64-arg "$(printf %s "$1" | base64)"',
		"nrxvt-buffer",
		table.concat(lines, "\n"),
	})
end)

-- Win+Shift+D types "hello world" as if typed (no Enter). The keysym is
-- the shifted "D". Note: i3 currently grabs Mod4+Shift+d itself, so this
-- only fires once that i3 binding is removed or changed.
api.bind("Mod4-Shift-D", function(t)
	api.write(t, "let's talk about this first, don't do anything yet")
end)

-- title hacks
nrxvt.api.on_title_change(function(t, title)
    local state, rest

    -- claude: "✳" while idle, a spinner while working. Any other title
    -- (e.g. the shell's once Claude Code exits) hides the marker, too.
    if title:sub(1, #"✳") == "✳" then
        rest = title:sub(#"✳" + 1)
        return "🔷" .. rest
    elseif title:match("^[◐◓◑◒]") then
        rest = title:sub(#"◐" + 1)
        return "🔶" .. rest
    else
        return title
    end
end)

-- Base16 Kokonai colors, including the extended palette entries.
opt.foreground = "#f8f8f2"
opt.background = "#272822"
opt.cursorColor = "#f8f8f2"
opt.color0 = "#272822"
opt.color1 = "#ff4535"
opt.color2 = "#a6e22e"
opt.color3 = "#fdd102"
opt.color4 = "#33b9f3"
opt.color5 = "#ae81ff"
opt.color6 = "#73e6e6"
opt.color7 = "#f8f8f2"
opt.color8 = "#99947b"
opt.color9 = "#ff4535"
opt.color10 = "#a6e22e"
opt.color11 = "#fdd102"
opt.color12 = "#33b9f3"
opt.color13 = "#ae81ff"
opt.color14 = "#73e6e6"
opt.color15 = "#f9f8f5"
opt.color16 = "#fd971f"
opt.color17 = "#f355a1"
opt.color18 = "#383830"
opt.color19 = "#49483e"
opt.color20 = "#a59f85"
opt.color21 = "#f5f4f1"
