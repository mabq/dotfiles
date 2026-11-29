--------------------------------------------------------------------------------
-- Notes
--------------------------------------------------------------------------------

-- Omarchy keybinds follow a plane pattern, make sure you follow that pattern.
--  https://omarchy.org/manual/hotkeys/

-- Omarchy default keybinds use the general purpose Hyprland dispatchers, which
-- do not work in all layout modes. Fullscreen windows in Scrolling layout are
-- not ideal.

--------------------------------------------------------------------------------
-- System
--------------------------------------------------------------------------------

-- Focus
--  Do not remap these, the default dispatchers move focus to the monitor on
--  that side once there’s no window left in that direction. The ones specific
--  to scrolling mode don't. For more information see:
--  https://omarchy.org/manual/monitors/#arranging-multiple-screens

-- Remove duplicated bind — use `SUPER + W`
hl.unbind "SUPER + Q"

-- Remove binds for quake workspace
hl.unbind "SUPER + grave"
hl.unbind "SUPER + SHIFT + grave"

-- New bind that is easier than `SUPER + CTRL + Tab`
o.bind("SUPER + b", "Back to last workspace", hl.dsp.focus { workspace = "previous_per_monitor" })

-- Inprove existing bins to that it does not change client (app) state
o.rebind(
  "SUPER + F",
  "Full screen (window)",
  hl.dsp.window.fullscreen_state {
    action = "toggle",
    internal = 2, -- window
    client = -1, -- app
    -- Without this, when going out of fullscreen in scrolling mode, the window
    -- occupies the full width, not the size it was before going full screen.
    layout_aware = false,
  }
)

-- Improve existing bind so that it does not change window state
o.rebind(
  "SUPER + CTRL + F",
  "Full screen (window content)",
  hl.dsp.window.fullscreen_state {
    action = "toggle",
    internal = -1, -- window
    client = 2, -- app
  }
)

-- New binds for fast column resize
o.bind("SUPER + BRACKETRIGHT", "Column resize up", hl.dsp.layout "colresize +conf")
o.bind("SUPER + BRACKETLEFT", "Column resize down", hl.dsp.layout "colresize -conf")

--------------------------------------------------------------------------------
-- Apps
--------------------------------------------------------------------------------

-- Rebind from Hey to iCloud mail
o.rebind("SUPER + SHIFT + E", "Email (iCloud)", { webapp = "https://www.icloud.com/mail/" })

-- Rebind from Signal to Whatsapp
o.rebind("SUPER + SHIFT + G", "WhatsApp", { webapp = "https://web.whatsapp.com/", focus = true })

-- New bind for Hex
o.bind_hold(
  "SUPER + h",
  "Dictate (Hex)",
  "/home/mabq/.local/bin/hex dictation start",
  "Stop dictating (Hex)",
  "/home/mabq/.local/bin/hex dictation stop"
)

-- Rebind from Files to Flea
o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea --gui" })
o.rebind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
--  Make flea the default file picker
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
