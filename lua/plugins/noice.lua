return {
  {
    "folke/noice.nvim",
    opts = {
      lsp = {
        -- Override Markdown rendering so that cmp and other plugins use Tree-sitter
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
        hover = {
          enabled = true,
        },
        signature = {
          enabled = true,
        },
      },
    },
  },
}
