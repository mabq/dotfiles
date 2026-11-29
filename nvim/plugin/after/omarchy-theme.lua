local function apply_omarchy_theme()
  local theme_file = vim.fn.expand "~/.local/state/omarchy/current/theme/neovim.lua"
  if vim.fn.filereadable(theme_file) == 0 then
    return
  end

  local ok, spec = pcall(dofile, theme_file)
  if not ok or type(spec) ~= "table" then
    return
  end

  -- Handle both single-table and list-of-tables plugin specs
  local entries = vim.islist(spec) and spec or { spec }
  for _, plugin in ipairs(entries) do
    if type(plugin) == "table" and plugin[1] == "LazyVim/LazyVim" then
      local cs = plugin.opts and plugin.opts.colorscheme
      if cs then
        pcall(vim.cmd.colorscheme, cs)
        return
      end
    end
  end
end

vim.api.nvim_create_autocmd({ "Signal", "User" }, {
  pattern = { "SIGUSR1", "LazyReload" },
  callback = function()
    vim.schedule(apply_omarchy_theme)
  end,
})

apply_omarchy_theme()
