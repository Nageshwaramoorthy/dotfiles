-- Screen
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.25 })

-- Programs that start with Hyprland
hl.on("hyprland.start", function()
hl.exec_cmd("noctalia")
hl.exec_cmd("/usr/libexec/kf6/polkit-kde-authentication-agent-1")
end)

-- Keyboard, touchpad, basic look
hl.config({
  input = { kb_layout = "us", follow_mouse = 1, touchpad = { natural_scroll = true } },
  general = { gaps_in = 5, gaps_out = 10, layout = "dwindle" },
  decoration = { rounding = 12, blur = { enabled = true, size = 3, passes = 2 } },
})

local mod = "SUPER"
local ipc = "noctalia msg "
local function run(key, desc, cmd)
hl.bind(key, hl.dsp.exec_cmd(cmd), { description = desc })
end

-- Apps
run(mod .. " + Return", "Open Terminal (Kitty)", "kitty")
run(mod .. " + E", "Open File Manager (Dolphin)", "dolphin")
run(mod .. " + B", "Open Browser (Firefox)", "firefox")

-- Noctalia menus
run(mod .. " + Space", "Toggle App Launcher", ipc .. "panel-toggle launcher")
run(mod .. " + S", "Toggle Control Center", ipc .. "panel-toggle control-center")
run(mod .. " + V", "Toggle Clipboard History", ipc .. "panel-toggle clipboard")
run(mod .. " + W", "Toggle Wallpaper Selector",ipc .."panel-toggle wallpaper")
run(mod .. " + N", "Toggle Notifications", ipc .. "panel-toggle control-center notifications")
run(mod .. " + P", "Toggle Power / Session Menu", ipc .. "panel-toggle session")
run(mod .. " + L", "Lock Screen", ipc .. "session lock")
run(mod .. " + comma", "Toggle Noctalia Settings", ipc .. "settings-toggle")
run("ALT + Tab", "Window Switcher", ipc .. "window-switcher")
run("Print", "Region Screenshot", ipc .. "screenshot-region")

-- Volume and brightness keys
run("XF86AudioRaiseVolume", "Volume Up", ipc .. "volume-up")
run("XF86AudioLowerVolume", "Volume Down", ipc .. "volume-down")
run("XF86AudioMute", "Mute Audio", ipc .. "volume-mute")
run("XF86MonBrightnessUp", "Brightness Up", ipc .. "brightness-up")
run("XF86MonBrightnessDown", "Brightness Down", ipc .. "brightness-down")
run("XF86AudioPlay", "Play / Pause Media", "playerctl play-pause")

-- Windows
hl.bind(mod .. " + Q", hl.dsp.window.close(), { description = "Close Active Window" })
hl.bind(mod .. " + F", hl.dsp.window.fullscreen(), { description = "Toggle Fullscreen" })
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle Floating Window" })
hl.bind(mod .. " + SHIFT + M", hl.dsp.exit(), { description = "Exit Hyprland" })
for _, d in ipairs({ "left", "right", "up", "down" }) do
  hl.bind(mod .. " + " .. d, hl.dsp.focus({ direction = d }), { description = "Focus Window " .. d })
  end

  -- Workspaces 1 to 5
  for i = 1, 5 do
    hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "Switch to Workspace " .. i })
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }), { description = "Move Window to Workspace " .. i })
    end

    -- Move and resize with the mouse
    hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move Window (Mouse)" })
    hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize Window (Mouse)" })

    -- Noctalia window and blur
    hl.window_rule({ match = { class = "dev.noctalia.Noctalia" }, float = true, size = { 1080, 920 } })
    hl.layer_rule({
      name = "noctalia",
      match = { namespace = "^noctalia-(bar-.+|notification|dock|panel)$" },
                  ignore_alpha = 0.5, blur = true, blur_popups = true,
    })

    -- Minimize & Restore
    hl.bind("SUPER + M", hl.dsp.exec_cmd([[noctalia msg plugin fr4j4/hyprland-minimize:service all minimize]]), { description = "minimize window" })
    hl.bind("SUPER + R", hl.dsp.exec_cmd([[noctalia msg plugin fr4j4/hyprland-minimize:service all restore-last]]), { description = "restore last window" })

require("rice")

-- For Noctalia Color templates
require("noctalia").apply_theme()
