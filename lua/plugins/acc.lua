-- ACC's Neovim plugin, loaded from a local ACC checkout. ACC_ROOT names that
-- checkout; set it in a machine-local shell file, not here. With ACC_ROOT unset,
-- or pointing where there is no editors/nvim, the plugin stays off.
local ACC_ROOT = vim.fn.expand(vim.env.ACC_ROOT or "")
local ACC_PLUGIN_DIR = ACC_ROOT .. "/editors/nvim"

-- The checkout's own acc-lsp build when it has one, else acc-lsp from PATH.
local ACC_LSP = ACC_ROOT .. "/acc-lsp"
if vim.fn.executable(ACC_LSP) ~= 1 then
  ACC_LSP = "acc-lsp"
end

return {
  {
    dir = ACC_PLUGIN_DIR,
    main = "acc",
    ft = "acc",
    enabled = ACC_ROOT ~= "" and vim.fn.isdirectory(ACC_PLUGIN_DIR) == 1,
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "neovim/nvim-lspconfig",
    },
    opts = {
      treesitter_dir = ACC_ROOT .. "/editors/tree-sitter-acc",
      lsp_cmd = { ACC_LSP },
    },
  },
}
