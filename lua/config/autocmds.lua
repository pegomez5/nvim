-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.g.is_transparent = false

-- Run it automatically if you change colorschemes later
local function apply_transparency()
  if not vim.g.is_transparent then
    return
  end

  -- A helper function that reads the existing color and ONLY deletes the background
  local function clear_bg(group)
    -- Get the current highlight definition from your colorscheme
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })

    -- Create a brand new table to satisfy the strict Lua type checker
    local clean_hl = {}

    -- Copy over every property (like foreground color, bold, italic) EXCEPT the backgrounds
    for key, value in pairs(hl) do
      if key ~= "bg" and key ~= "ctermbg" then
        clean_hl[key] = value
      end
    end

    -- Re-apply the perfectly clean, background-free highlight group
    vim.api.nvim_set_hl(0, group, clean_hl)
  end

  -- Apply this surgical strike to every single structural and Snacks element
  local groups = {
    -- Core Neovim
    "Normal",
    "NormalNC",
    "NonText",
    "TabLineFill",

    -- Snacks
    "SnacksNormal",
    "SnacksNormalNC",
    "SnacksPicker",
    "SnacksPickerInput",
    "SnacksPickerInputBorder",
    "SnacksPickerInputTitle",
    "SnacksPickerList",
  }

  for _, group in ipairs(groups) do
    clear_bg(group)
  end
end

-- Create a transparent-background FloatBorder for Blink.cmp
local function set_clear_border()
  local hl = vim.api.nvim_get_hl(0, { name = "FloatBorder", link = false })
  vim.api.nvim_set_hl(0, "FloatBorder", {
    fg = hl.fg,
    bg = "NONE",
  })
end

-- Re-apply whenever the colorscheme changes/loads
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = set_clear_border,
})

-- Apply transparency settings every time colorscheme is ran
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = apply_transparency,
})

-- Run transparency settings after snacks loads
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    -- vim.schedule defers the function to the main event loop, ensuring
    -- it runs after all background theme-loading tasks are 100% complete.
    vim.schedule(apply_transparency)
    vim.schedule(set_clear_border)
  end,
})

vim.api.nvim_create_user_command("ToggleTransparency", function()
  vim.g.is_transparent = not vim.g.is_transparent

  if vim.g.colors_name then
    vim.cmd("colorscheme " .. vim.g.colors_name)
  end

  local state = vim.g.is_transparent and "ON" or "OFF"
  vim.notify("Transparency is now " .. state, vim.log.levels.INFO)
end, { desc = "Toggle background transparency and reload theme" })
