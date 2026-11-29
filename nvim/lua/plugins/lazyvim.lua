--  `./theme.lua` is a symlink pointing to the file that Omarchy changes
--  whenever the Omarchy theme changes. The content of that file trigger
--  the installation of LazyVim (the distro). This files explicitly
--  disables that plugin to avoid its installation.

return {
  "LazyVim/LazyVim",
  enabled = false,
}
