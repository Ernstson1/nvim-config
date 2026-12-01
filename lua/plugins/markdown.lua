return {
  "stevearc/conform.nvim",
  opts = {
    formatters = {
      prettier = {
        prepend_args = function(_, ctx)
          -- Wrap prose at prettier's default 80 columns, matching markdownlint's MD013
          local args = { "--prose-wrap", "always" }
          -- CLI flags override .prettierrc, so only force the indent width for Markdown
          if vim.bo[ctx.buf].filetype == "markdown" then
            vim.list_extend(args, { "--tab-width", "4" })
          end
          return args
        end,
      },
    },
  },
}
