return {
  'folke/trouble.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
  config = function()
    vim.keymap.set('n', '<leader>xx', function()
      require('trouble').toggle()
    end)
    vim.keymap.set('n', '<leader>xj', function()
      require('trouble').next { skip_groups = true, jump = true }
    end)
    vim.keymap.set('n', '<leader>xk', function()
      require('trouble').previous { skip_groups = true, jump = true }
    end)
  end,
}
