---@brief
---
--- Personal autocmd

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("close_with_q", { clear = true }),
  pattern = {
    "help",
    "qf",
    "terminal",
    "vim",
    "netrw",
    "nvim-pack",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.schedule(function()
      vim.keymap.set("n", "q", function()
        pcall(vim.cmd, "close")
        pcall(vim.api.nvim_buf_delete, event.buf, { force = true })
      end, {
        buffer = event.buf,
        silent = true,
        desc = "Quit buffer",
      })
    end)
  end,
})

vim.api.nvim_create_autocmd("UIEnter", {
  callback = function()
    vim.opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"
  end,
})

vim.api.nvim_create_autocmd('TextYankPost', { -- Flash the yank
  callback = function()
    vim.hl.hl_op()
  end,
})
