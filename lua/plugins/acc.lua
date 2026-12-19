-- ACC's Neovim plugin, loaded from a local ACC checkout. ACC_ROOT names that
-- checkout; set it in a machine-local shell file, not here. With ACC_ROOT unset
-- or empty the plugin stays off. Set but without editors/nvim, it stays off and
-- Neovim warns at startup.
local ACC_ROOT = vim.env.ACC_ROOT or ""
if ACC_ROOT ~= "" then
  -- normalize expands a leading ~ and $VARs only: no globs, no backticks.
  ACC_ROOT = vim.fs.abspath(vim.fs.normalize(ACC_ROOT))
end
local ACC_PLUGIN_DIR = ACC_ROOT .. "/editors/nvim"
local ENABLED = ACC_ROOT ~= "" and vim.fn.isdirectory(ACC_PLUGIN_DIR) == 1
if ACC_ROOT ~= "" and not ENABLED then
  vim.schedule(function()
    vim.notify("acc: ACC_ROOT has no editors/nvim, plugin off: " .. ACC_ROOT, vim.log.levels.WARN)
  end)
end

-- The checkout's own acc-lsp build when it has one, else acc-lsp from PATH.
local ACC_LSP = ACC_ROOT .. "/acc-lsp"
if vim.fn.executable(ACC_LSP) ~= 1 then
  ACC_LSP = "acc-lsp"
end

return {
  {
    dir = ACC_PLUGIN_DIR,
    name = "acc",
    main = "acc",
    ft = "acc",
    enabled = ENABLED,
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
