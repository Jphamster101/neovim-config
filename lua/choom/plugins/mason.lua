return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- import mason
    local mason = require("mason")

    -- import mason-lspconfig
    local mason_lspconfig = require("mason-lspconfig")

    local mason_tool_installer = require("mason-tool-installer")

    -- enable mason and configure icons
    mason.setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    })

    mason_lspconfig.setup({
      -- enabling is handled explicitly in lspconfig.lua, so turn off
      -- mason-lspconfig's automatic enabling to keep ordering predictable.
      automatic_enable = false,
      -- list of language servers for mason to install automatically.
      -- add or remove names here for the languages you use.
      ensure_installed = {
        "lua_ls", -- lua
        "ts_ls", -- typescript / javascript
        "html", -- html
        "cssls", -- css
        "pyright", -- python
      },
    })

    mason_tool_installer.setup({
      -- formatters used by conform.nvim (see formatting.lua)
      ensure_installed = {
        "stylua", -- lua formatter
        "prettier", -- js / ts / html / css / json / yaml / markdown formatter
        "isort", -- python import sorter
        "black", -- python formatter
      },
    })
  end,
}
