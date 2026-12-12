-- Desktop monitor
hl.monitor({
    output = "desc:AOC AG326UD 10PRAJA000382",
    mode = "3840x2160@165",
    position = "auto",
    scale = "1.5",
})
-- Laptop monitor
hl.monitor({
    output = "desc:Samsung Display Corp. 0x4215 0x0000FFA1",
    mode = "preferred",
    position = "auto",
    scale = "1.5",
})

-- Variables
local terminal = "ghostty"
local menu = "rofi -show drun"
local screenshot = "slurp | grim -g - - | wl-copy"
local main_mod = "SUPER"
local wallpaper = "hyprpaper"
local bar = "waybar"
local notifications = "dunst"

-- Start up execution
hl.on("hyprland.start", function()
    hl.exec_cmd(wallpaper)
    hl.exec_cmd(bar)
    hl.exec_cmd(notifications)
end)

-- Environment variables
hl.env("XCURSOR_SIZE", "28")
hl.env("HYPRCURSOR_SIZE", "28")

-- Appearance
hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 0,
        col = {
            active_border = "rgb(777777)",
            inactive_border = "rgb(444444)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        rounding = 0,
    },
    animations = { enabled = false },
    dwindle = { preserve_split = true },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

-- Input
hl.config({
    input = {
        kb_layout = "se",
        kb_variant = "nodeadkeys",
        touchpad = { natural_scroll = true },
	accel_profile = "flat",
    },
    xwayland = { force_zero_scaling = true },
})
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.bind(main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Program execution 
hl.bind(main_mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind("SHIFT + ALT + l", hl.dsp.exec_cmd("hyprlock"))
hl.bind(main_mod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(main_mod .. " + SHIFT + E", hl.dsp.exec_cmd(
    "command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
))
hl.bind(main_mod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(main_mod .. " + P", hl.dsp.exec_cmd(screenshot))

-- Focus and window moving
hl.bind(main_mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(main_mod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(main_mod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(main_mod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(main_mod .. " + SHIFT + h", hl.dsp.window.swap({ direction = "left" }))
hl.bind(main_mod .. " + SHIFT + l", hl.dsp.window.swap({ direction = "right" }))
hl.bind(main_mod .. " + SHIFT + k", hl.dsp.window.swap({ direction = "up" }))
hl.bind(main_mod .. " + SHIFT + j", hl.dsp.window.swap({ direction = "down" }))

-- Workspace switching and moving
for workspace = 1, 10 do
    local key = workspace % 10
    hl.bind(main_mod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind(main_mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

-- Multimedia keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
