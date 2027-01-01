---@brief
---
--- Plugin management via vim.pack (built-in since Nvim 0.12). See :h vim.pack

vim.pack.add({
  "https://github.com/ellisonleao/gruvbox.nvim",
  "https://github.com/mason-org/mason.nvim",
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/stevearc/oil.nvim',
})

-- gruvbox colorscheme
require("gruvbox").setup({
  transparent_mode = true,
})
vim.cmd.colorscheme("gruvbox")

-- mason package manager
require("mason").setup()

-- nvim treesitter
require("nvim-treesitter").install({ "fish", "python", "bash", "beancount" })
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'fish', 'python', 'bash', 'beancount' },
  callback = function() vim.treesitter.start() end,
})

local hooks = function(ev)
  local name, kind = ev.data.spec.name, ev.data.kind
  if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
    vim.cmd("TSUpdate")
  end
end
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })

-- gitsigns
local gitsigns = require('gitsigns')
gitsigns.setup({
  on_attach = function(bufnr)
    -- Navigation
    vim.keymap.set('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal({ vim.v.count1 .. ']c', bang = true })
      else
        gitsigns.nav_hunk('next')
      end
    end)

    vim.keymap.set('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal({ vim.v.count1 .. '[c', bang = true })
      else
        gitsigns.nav_hunk('prev')
      end
    end)

    vim.keymap.set('n', '<leader>gh', gitsigns.preview_hunk, { buf = bufnr, desc = 'Preview hunk of the current line' })
    vim.keymap.set('n', '<leader>gb', gitsigns.blame_line, { buf = bufnr, desc = 'Git blame current line' })
  end,
})

-- file explorer
require("oil").setup({
  delete_to_trash = true,
  skip_confirm_for_simple_edits = true,
  cleanup_delay_ms = 10,
  keymaps = {
    ['<C-s>'] = false,
  }
})
