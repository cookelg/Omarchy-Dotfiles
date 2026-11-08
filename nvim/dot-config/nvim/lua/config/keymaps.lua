-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.del('n', '<leader>l')
vim.keymap.set('n', '<A-j>', '<nop>')
vim.keymap.set('n', '<A-k>', '<nop>')
vim.keymap.set('n', '<A-l>', '<nop>')
vim.keymap.set('n', '<A-h>', '<nop>')

vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z :delmarks z<CR>h")
vim.keymap.set("n", "<leader>o", "mzo<ESC>`zO<ESC>`z :delmarks z<CR>", { desc = "insert emptyline above/below" })

vim.keymap.set("n", "<C-d>", "<C-d>zz") --scroll and keep centered
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>p", '"_dP', { desc = "Paste, but don't replace yank buffer" })
vim.keymap.set("v", "<leader>p", '"_dP', { desc = "Paste, but don't replace yank buffer" })

vim.keymap.set("n", "<leader>y", '"+y', { desc = "Yank into system clipboard" })
vim.keymap.set("v", "<leader>y", '"+y', { desc = "Yank into system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+Yp', { desc = "Yank into system clipboard" })

vim.keymap.set("n", "Q", "<nop>")
