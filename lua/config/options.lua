-- Modified by Isac Ernstsson from the LazyVim starter (Apache-2.0, see LICENSE)
-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.autowrite = true -- Enable auto write
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Soft-wrap long lines instead of scrolling sideways (LazyVim already sets linebreak, so wraps happen at word boundaries)
vim.opt.wrap = true

-- snacks.scroll doesn't animate mouse/trackpad scrolling, so scroll 1 line per step to make the trackpad feel smooth
vim.opt.mousescroll = "ver:1,hor:2"
