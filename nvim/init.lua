-- Minimal Neovim config: built-ins only, no plugins.
vim.g.mapleader = " "

local o = vim.opt
o.number = true
o.signcolumn = "yes"
o.scrolloff = 5
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.undofile = true

-- System clipboard locally; over SSH leave it alone (Neovim falls back to OSC 52)
if not vim.env.SSH_TTY then
  o.clipboard = "unnamedplus"
end

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")
