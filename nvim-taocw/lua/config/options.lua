---@brief
---
--- variables and options

-- set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Host providers (must be set before any plugin loads)
vim.g.python3_host_prog = "$HOME/workspace/venv/base/bin/python"
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.list = true
vim.opt.scrolloff = 4
vim.opt.virtualedit = "block"
vim.opt.shortmess:append("I")
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.smartindent = true
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"

-- fuzzy: Enable fuzzy-matching for completion candidates
-- menuone: Use the popup menu also when there is only one match
-- noinsert: Select the first match, but do not insert until we hit <C-y>
-- popup: Show extra information about the currently selected match
vim.o.completeopt = 'fuzzy,menuone,noinsert,popup'
