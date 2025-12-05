-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local Util = require("lazyvim.util")

-- Switch to normal mode with JK
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })

-- override find files
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { noremap = true, silent = true })
vim.keymap.set(
  "n",
  "<leader><space>",
  "<cmd>Telescope buffers<CR>",
  { noremap = true, silent = true, desc = "Buffers" }
)
vim.keymap.set("n", "<C-_>", "<cmd>Telescope find_files<CR>", { noremap = true, silent = true })

-- override <leader>bb : originally switch to the next buffer
vim.keymap.set("n", "<leader>bb", function()
  require("mini.bufremove").delete(0, false)
end, { noremap = true, silent = true, desc = "Delete buffer" })

vim.keymap.set("n", "<leader>bB", function()
  require("mini.bufremove").delete(0, true)
end, { noremap = true, silent = true, desc = "Delete buffer (force)" })

-- grep word under the cursor
vim.keymap.set("n", "ge", "<cmd>Telescope grep_string<CR>", { noremap = true, silent = true })
vim.keymap.set("v", "ge", "<cmd>Telescope grep_string<CR>", { noremap = true, silent = true })

-- delete window
vim.keymap.set("n", "<leader>ww", "<C-W>c", { desc = "Delete Window" })

-- Switch between header/source files (c++)
vim.keymap.set(
  "n",
  "<leader>h",
  "<cmd>ClangdSwitchSourceHeader<CR>",
  { noremap = true, silent = true, desc = "Switch Source/Header" }
)

-- Floating terminal
local lazyterm = function()
  Util.float_term(nil, { cwd = Util.get_root() })
end
vim.keymap.set("n", "<c-\\>", lazyterm, { noremap = true, silent = true })

-- Comments

-- 's' to delete character and enter insert mode
vim.keymap.set("n", "s", "cl", { noremap = true, desc = "Delete character and insert" })

-- Shift+S in visual mode to trigger surround (wait for input)
-- Set up after plugins load to ensure nvim-surround is available
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    -- Map S in visual mode to trigger surround
    -- This works even without treesitter parsers
    vim.keymap.set("v", "S", function()
      -- Save the visual selection marks
      local start_line = vim.fn.line("'<")
      local end_line = vim.fn.line("'>")
      local start_col = vim.fn.col("'<")
      local end_col = vim.fn.col("'>")
      
      -- Yank the visual selection
      vim.cmd("normal! y")
      
      -- Use nvim-surround's gS command (surround with yanked text)
      -- This will wait for the surround character input
      vim.cmd("normal! gS")
    end, { noremap = true, desc = "Surround selection" })
  end,
})

-- Flutter
vim.keymap.set("n", "<leader>F", "<cmd>Telescope flutter commands<CR>", { noremap = true, silent = true })

-- Remove keymaps
vim.keymap.del("n", "<leader>`") -- <S-H> <S-L>
vim.keymap.del("n", "<leader>bd") -- remapped to <leader>bb
vim.keymap.del("n", "<leader>bD") -- remapped to <leader>BB
vim.keymap.del("n", "<leader>wd") -- remapped to <leader>ww
