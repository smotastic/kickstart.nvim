-- Open ~/.config/nvim/cheatsheet.md in a floating window.
local M = {}

local path = vim.fn.stdpath 'config' .. '/cheatsheet.md'

function M.open()
  local buf = vim.fn.bufadd(path)
  vim.fn.bufload(buf)
  vim.bo[buf].buflisted = false

  local width = math.min(90, vim.o.columns - 4)
  local height = vim.o.lines - 6
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = 2,
    style = 'minimal',
    border = 'rounded',
    title = ' Cheatsheet ',
    title_pos = 'center',
  })
  vim.wo[win].wrap = false

  -- Reload the file if it changed on disk since the last open.
  vim.cmd 'silent! checktime'

  local function close()
    if vim.bo[buf].modified then
      local ok, err = pcall(vim.api.nvim_buf_call, buf, function() vim.cmd 'silent write' end)
      if not ok then vim.notify('Cheatsheet not saved: ' .. err, vim.log.levels.WARN) end
    end
    if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, true) end
  end
  vim.keymap.set('n', 'q', close, { buffer = buf, nowait = true, desc = 'Close cheatsheet' })
  vim.keymap.set('n', '<Esc>', close, { buffer = buf, nowait = true, desc = 'Close cheatsheet' })
end

function M.setup()
  vim.keymap.set('n', '<leader>?', M.open, { desc = 'Open cheatsheet [?]' })
end

return M
