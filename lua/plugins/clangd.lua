return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
      },
      formatters = {
        ["clang-format"] = {
          -- clangd's --fallback-style only takes named styles (llvm = 2 spaces), so format with clang-format.
          -- A project's .clang-format still wins; otherwise use LLVM with 4-space indents.
          prepend_args = function(_, ctx)
            local found = vim.fs.find({ ".clang-format", "_clang-format" }, { upward = true, path = ctx.dirname })[1]
            return { found and "--style=file" or "--style={BasedOnStyle: LLVM, IndentWidth: 4}" }
          end,
        },
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "clang-format" } },
  },
}
