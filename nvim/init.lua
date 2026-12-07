-- Bootstrap lazy.nvim (the plugin manager)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/site")

-- Initialize lazy.nvim and define our plugins
require("lazy").setup({
  {
    'akinsho/toggleterm.nvim',
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 15,                     -- Sets the height of the bottom terminal
        open_mapping = [[<C-t>]],      -- Shortcut to open/close: Ctrl + t
        direction = 'horizontal',      -- Puts it at the bottom like an IDE
      })
    end
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",  
      "MunifTanjim/nui.nvim",
    },
    config = function()
      -- This maps 'Ctrl + n' to open/close the file sidebar
      vim.keymap.set('n', '<C-n>', ':Neotree toggle left<CR>', { silent = true })
    end
  },

  {
    'nvim-java/nvim-java',
    dependencies = {
      'neovim/nvim-lspconfig',
    },
    config = function()
      require('java').setup()
      vim.lsp.enable('jdtls')
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({ "java" })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function()
          vim.treesitter.start()
        end,
      })
    end,
  },

  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
 })

  vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]])

