return {
  'nvim-neotest/neotest',
  lazy = false,
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-neotest/nvim-nio',
    'nvim-treesitter/nvim-treesitter',
    'nvim-neotest/neotest-jest',
    'nvim-neotest/neotest-python',
    'rcasia/neotest-java',
  },
  cmds = {
    'Neotest run',
  },
  keys = {
    { '<leader>tl', '<cmd>Neotest summary toggle <cr>', desc = 'test list' },
    { '<leader>to', '<cmd>Neotest output open <cr>', desc = 'test list' },
    { '<leader>tr', '<cmd>Neotest run <cr>', desc = 'run nearest test' },
    { '<leader>tp', '<cmd>Neotest run last<cr>', desc = 'run last test' },
    { '<leader>tf', '<cmd>Neotest run file<cr>', desc = 'run test file' },
  },
  config = function()
    require('neotest').setup {
      discovery = { enabled = true },
      icons = {
        expanded = '',
        child_prefix = '',
        child_indent = '',
        final_child_prefix = '',
        non_collapsible = '',
        collapsed = '',

        passed = '',
        running = '',
        failed = '',
        unknown = '',
      },
      adapters = {
        require 'neotest-python' {},
        require 'neotest-java' {
          ignore_wrapper = false, -- whether to ignore maven/gradle wrapper
          junit_jar = nil,
          dap = { justMyCode = false },
        },
        require 'neotest-jest' {},
      },
      config = {
        output_panel = { open_on_run = true },
      },
    }
  end,
}
