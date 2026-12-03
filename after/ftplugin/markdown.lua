-- Match prettier and markdownlint (MD007): nested lists indent 2 spaces.
-- Neovim's own markdown ftplugin sets 4, so this has to run after it.
vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2
vim.opt_local.softtabstop = 2
