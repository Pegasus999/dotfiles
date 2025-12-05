-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- TypeScript keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("typescript-keymaps", { clear = true }),
  callback = function(event)
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client.name == "tsserver" then
      vim.keymap.set("n", "<leader>co", "<cmd>TypescriptOrganizeImports<cr>", {
        buffer = event.buf,
        desc = "Organize Imports",
      })
      vim.keymap.set("n", "<leader>cR", "<cmd>TypescriptRenameFile<cr>", {
        buffer = event.buf,
        desc = "Rename File",
      })
    end
  end,
})
