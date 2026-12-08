-- Java tooling: nvim-jdtls (test runner, refactorings, debug glue for jdtls)
-- and the debugger plugins (nvim-dap with its UI). jdtls itself is started per
-- Java buffer from ftplugin/java.lua. The which-key groups live in init.lua.

vim.pack.add {
  'https://github.com/mfussenegger/nvim-jdtls',
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/nvim-neotest/nvim-nio', -- required by nvim-dap-ui
  'https://github.com/rcarriga/nvim-dap-ui',
}

-- The debugger is set up in lua/custom/debugger.lua, which loads on the
-- first use of one of these keys instead of at startup.
local function dap() return require('custom.debugger').dap end
local function dapui() return require('custom.debugger').dapui end

vim.keymap.set('n', '<leader>db', function() dap().toggle_breakpoint() end, { desc = 'Debug: toggle [B]reakpoint' })
vim.keymap.set('n', '<leader>dB', function() dap().set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, { desc = 'Debug: conditional [B]reakpoint' })
vim.keymap.set('n', '<leader>dc', function() dap().continue() end, { desc = 'Debug: start / [C]ontinue' })
vim.keymap.set('n', '<leader>di', function() dap().step_into() end, { desc = 'Debug: step [I]nto' })
vim.keymap.set('n', '<leader>do', function() dap().step_over() end, { desc = 'Debug: step [O]ver' })
vim.keymap.set('n', '<leader>dO', function() dap().step_out() end, { desc = 'Debug: step [O]ut' })
vim.keymap.set('n', '<leader>dq', function() dap().terminate() end, { desc = 'Debug: [Q]uit session' })
vim.keymap.set('n', '<leader>du', function() dapui().toggle() end, { desc = 'Debug: toggle [U]I panels' })
vim.keymap.set('n', '<leader>dr', function() dap().repl.toggle() end, { desc = 'Debug: toggle [R]EPL' })
