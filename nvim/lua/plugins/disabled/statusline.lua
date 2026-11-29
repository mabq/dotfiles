return {
  {
    -- Replaced with Omarchy's `lualine-transparent.lua` plugin, which removes
    -- the background of the status line.
    enabled = false,
    "https://github.com/nvim-mini/mini.nvim",
    config = function()
      local statusline = require "mini.statusline"
      statusline.setup { use_icons = true }
    end,
  },
}
