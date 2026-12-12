local main = hyde.config.modifiers.main
local close = function()
    local window = hl.get_active_window()
    if not window then return end
    if window.class == "Steam" and window.xwayland then
        hl.dispatch(hl.dsp.exec_cmd("xdotool getactivewindow windowunmap"))
    else
        hl.dispatch(hl.dsp.window.close())
    end
end
local close_options = { description = "[Window Management] close focused window (keep Steam running)" }
hl.bind(main .. " + Q", close, close_options)
hl.bind("ALT + F4", close, close_options)

-- XKB keycodes for physical right Alt and right Control. In latam, right Alt
-- produces ISO_Level3_Shift. Track the physical chord independently of XKB
-- modifiers so right Control by itself can never toggle the bar.
local right_alt_down = false
hl.on("input.keyboard.key", function(keycode, _, state)
    if keycode == 108 then
        right_alt_down = state ~= 0
    elseif keycode == 105 and state == 1 and right_alt_down then
        hl.dispatch(hl.dsp.exec_cmd("hyde-shell waybar --hide"))
    end
end)
