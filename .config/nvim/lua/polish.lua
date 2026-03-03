-- This file runs after plugin setup. Keep custom one-off behavior here.
local group = vim.api.nvim_create_augroup("CajonDesastreAutosave", { clear = true })
local target = vim.fn.expand "~/cajon-desastre.txt"

vim.api.nvim_create_autocmd("BufEnter", {
  group = group,
  pattern = target,
  callback = function()
    vim.opt_local.updatetime = 1500
    -- Disable swap only for this file to avoid recurring .swp recovery prompts.
    vim.opt_local.swapfile = false
  end,
})

vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI", "InsertLeave", "FocusLost" }, {
  group = group,
  pattern = target,
  callback = function() vim.cmd "silent! update" end,
})
