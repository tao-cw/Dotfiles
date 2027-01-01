---@brief
---
--- https://github.com/luals/lua-language-server
---
--- Lua language server.
--- See Also: https://github.com/neovim/nvim-lspconfig/blob/master/lsp/lua_ls.lua
---

return {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.git' },
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = { library = { vim.env.VIMRUNTIME } },
    },
  },
}
