-- Trailing whitespace and extra blank lines at the end of the file for files that have no real formatter.
-- Listed per filetype instead of conform's "_" fallback, which would also replace LSP formatting (jdtls, omnisharp).
local filetypes = { "gitignore", "gitattributes", "gitconfig", "make", "conf", "editorconfig", "dockerfile", "text" }

local formatters_by_ft = {}
for _, filetype in ipairs(filetypes) do
  formatters_by_ft[filetype] = { "trim_whitespace", "trim_newlines" }
end

return {
  "stevearc/conform.nvim",
  opts = { formatters_by_ft = formatters_by_ft },
}
