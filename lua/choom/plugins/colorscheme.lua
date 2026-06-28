tokyonight = "folke/tokyonight.nvim"
catppuccin = "catppuccin/nvim"
gruvbox_material = "sainnhe/gruvbox-material"

return {
  {
    catppuccin,
    -- gruvbox_material,
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      -- require("gruvbox-material").setup({
      --   -- style = "macchiato",
      --   style = "dark",
      -- })
      -- load the colorscheme here
      vim.cmd([[colorscheme catppuccin-macchiato]])
    end,
  },
}
