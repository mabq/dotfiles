-- For defaults see /etc/skel/.config/hypr

hl.config {
  general = {
    -- layout = "scrolling",

    border_size = 2,

    gaps_out = 2,
    gaps_in = 3,
  },

  binds = {
    -- workspace_back_and_forth = true,
  },

  decoration = {
    rounding = 1,
  },

  scrolling = {
    fullscreen_on_one_column = false,
    column_width = 0.66,
    focus_fit_method = 0, -- 0 center, 1 fit, 2 clamped_center
    explicit_column_widths = "0.33, 0.50, 0.66, 0.80, 0.90, 0.98, 1",
    wrap_focus = false,
    wrap_swapcol = false,
  },
}

-- Borders for floating windows
-- hl.window_rule {
--   name = "no-brave-border",
--   match = { float = true },
--   border_size = 2,
-- }

-- No gaps when there's only one visible tiled window (or a maximized one)
-- hl.workspace_rule {
--   workspace = "w[tv1]s[false]",
--   border_size = 0,
-- }

-- Disable animation of special workspace
hl.animation { leaf = "specialWorkspaceIn", enabled = 0 }
hl.animation { leaf = "specialWorkspaceOut", enabled = 0 }

-- Application transparency the hyprland way
hl.window_rule {
  match = { class = "foot" },
  opacity = "0.97 override 0.97 override 0.97 override", -- active inactive fullscreen
}
