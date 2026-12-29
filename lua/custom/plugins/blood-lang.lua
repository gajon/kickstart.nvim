vim.pack.add({ 'https://github.com/anomalyco/blood' }, {
  load = function(plugin)
    vim.opt.rtp:append(plugin.path .. '/editors/nvim')
    vim.cmd 'runtime! ftdetect/blood.lua'
  end,
})

-- Run `:TSInstall blood` to install the parser
vim.api.nvim_create_autocmd('User', {
  pattern = 'TSUpdate',
  callback = function()
    require('nvim-treesitter.parsers').blood = {
      install_info = {
        url = 'https://github.com/anomalyco/tree-sitter-blood',
      },
    }
  end,
})
