return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                pycodestyle = {
                  ignore = { "W291" },
                  -- You can add maxLineLength = 100 here too if needed
                  maxLineLength = 100,
                },
                -- If you also use flake8 through pylsp, you may need to ignore it there too:
                -- flake8 = { ignore = { "W291" } },
              },
            },
          },
        },
      },
    },
  },
}
