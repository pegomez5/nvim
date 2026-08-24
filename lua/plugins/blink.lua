return {
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = {
          border = "rounded",
          winhighlight = "Normal:None,FloatBorder:FloatBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
          draw = {
            -- Arranges the columns: Icon first, then Label, then Source
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "source_name" },
            },
            components = {
              source_name = {
                text = function(ctx)
                  return "[" .. ctx.source_name .. "]"
                end,
                highlight = "Comment",
              },
            },
          },
        },
        documentation = {
          window = {
            border = "rounded",
            winhighlight = "Normal:None,FloatBorder:FloatBorder,CursorLine:BlinkCmpDocCursorLine,Search:None",
          },
        },
      },
      signature = {
        window = {
          border = "rounded",
          winhighlight = "Normal:None,FloatBorder:FloatBorder",
        },
      },
      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
      },

      -- Sorting: Order results by exact match, then by type, then rank
      fuzzy = {
        sorts = { "exact", "kind", "score", "sort_text" },
      },

      -- Sorting: Boost LSP results above snippets
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          lsp = {
            name = "LSP",
            score_offset = 100, -- Heavily boosts LSP suggestions to the top
          },
          snippets = {
            name = "Snippets",
            score_offset = -10, -- Pushes snippets down the list
          },
        },
      },
    },
  },
}
