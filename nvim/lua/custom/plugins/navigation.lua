-- Navigation plugins: mini.files (directory buffer).
--
-- Telescope (<leader>sf) remains the main way to find a file by name.

-- [[ mini.files ]] part of mini.nvim, already installed in init.lua
-- Miller-column file browser. Edit the buffer (rename, delete, create lines)
-- then press `=` to apply the changes to disk. `-` goes up, `<CR>` enters/opens.
require('mini.files').setup {
  windows = {
    preview = true,
    width_preview = 60,
  },
}

vim.keymap.set('n', '-', function()
  -- Open at the current file when the buffer is a real file, otherwise at cwd
  local buf_name = vim.api.nvim_buf_get_name(0)
  local path = vim.fn.filereadable(buf_name) == 1 and buf_name or vim.fn.getcwd()
  MiniFiles.open(path)
end, { desc = 'Open mini.files at current file' })
