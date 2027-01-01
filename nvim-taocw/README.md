# nvim-taocw

Minimal Neovim config, plugins managed by the built-in [vim.pack](https://neovim.io/doc/user/pack.html#vim.pack) (Nvim 0.12+).

## layout

```
init.lua              entry point: globals + module loading
lua/config/
  options.lua         vim options
  keymaps.lua         key mappings
  autocmds.lua        autocommands
  plugins.lua         vim.pack spec + plugin setup
  lsp.lua             LSP enablement
lsp/                  native vim.lsp.Config server configs (clangd, beancount, lua_ls, ...)
ftplugin/             filetype-local settings (netrw)
nvim-pack-lock.json   plugin revisions lockfile (keep in git)
```

## plugins

- [gruvbox.nvim](https://github.com/ellisonleao/gruvbox.nvim) — colorscheme
- [mason.nvim](https://github.com/mason-org/mason.nvim) — package manager for neovim
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim—treesitter) — nvim treesitter configurations and abstraction layer
- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) — git integration for buffers
- [oil.nvim](https://github.com/stevearc/oil.nvim) -  neovim file explorer

## lsp

`:h lsp`
Server configs in `lsp/*.lua` are loaded natively (no [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) needed).

Find [Language Server](https://microsoft.github.io/language-server-protocol/implementors/servers/)
