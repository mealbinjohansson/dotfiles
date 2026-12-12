-- Navigation
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.scrolloff = 10
vim.o.sidescrolloff = 10

-- Indenting
vim.o.tabstop = 8
vim.o.shiftwidth = 0
vim.o.softtabstop = -1
vim.o.expandtab = false

-- Formatting & Wrapping
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.colorcolumn = "80"

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.incsearch = true

-- Interface
vim.o.signcolumn = "yes"
vim.o.laststatus = 3
vim.o.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- File handling
vim.o.undofile = true
vim.o.autoread = true
vim.opt.clipboard = "unnamedplus"
