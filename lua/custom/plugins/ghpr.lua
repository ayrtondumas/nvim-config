return {
  dir = vim.fn.expand '~/Documents/perso/ghpr/ghpr.nvim',
  config = function()
    require('ghpr').setup()
  end,
}
