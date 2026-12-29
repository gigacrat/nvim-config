return {
  "williamboman/mason-lspconfig.nvim",
  -- setup() enables installed servers, whose configs come from nvim-lspconfig,
  -- so it must only run as a dependency of that plugin.
  lazy = true,
  dependencies = {
    "williamboman/mason.nvim",
  },
  config = function()
    require("mason-lspconfig").setup({
      -- LSP servers to install automatically
      ensure_installed = {
        "lua_ls",      -- Lua
        "pyright",     -- Python
        "ts_ls",       -- TypeScript/JavaScript
        "bashls",      -- Bash
        "jsonls",      -- JSON
        "yamlls",      -- YAML
      },
      automatic_installation = true,
    })
  end,
}
