return {
  {
    "folke/snacks.nvim",
    opts = {
      -- 3. Your existing explorer config
      picker = {
        sources = {
          explorer = {
            layout = {
              layout = {
                position = "left",
                width = 0.2,
              },
            },
          },
        },
      },
    },
  },
}
