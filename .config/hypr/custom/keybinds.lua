hl.bind("CTRL+SUPER+ALT+Slash", hl.dsp.exec_cmd("xdg-open ~/.config/hypr/custom/keybinds.lua"), {description = "Edit user keybinds"} )


hl.unbind("SUPER + ALT + F")

hl.bind("SUPER + ALT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),

    { description = "Window: Maximize" })



hl.unbind("SUPER + D")

hl.bind("SUPER + D", function()
    hl.dispatch(hl.dsp.workspace.toggle_special("discord"))
    hl.dispatch(hl.dsp.exec_cmd("pgrep discord || discord"))
end, { description = "App: Discord (scratchpad)" })

-- Super tap opens search/overview, but any key press during the chord cancels it
local superHeld = false
hl.on("input.keyboard.key", function(code, _, state)
    if code == 133 or code == 134 then -- Super_L / Super_R
        superHeld = state ~= 0
    elseif superHeld and state ~= 0 then
        hl.dispatch(hl.dsp.global("quickshell:searchToggleReleaseInterrupt"))
    end
end)
