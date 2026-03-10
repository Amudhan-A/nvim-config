
-- ======================
-- LEADER
-- ======================
vim.g.mapleader = " "




-- BOOTSTRAP LAZY
-- ======================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      config = function()
        require("nvim-treesitter").setup({
            ensure_installed = { "python", "lua" },
            highlight = { enable = true },
        })
      end,
  },
  { import = "plugins" },  -- also loads lua/plugins/*.lua
})













-- ======================
-- BASIC OPTIONS
-- ======================
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.clipboard = "unnamedplus"
vim.o.winborder = "rounded"

vim.opt.completeopt = { "menuone", "noselect" }
vim.o.updatetime = 200


-- ======================
-- BASIC KEYMAPS
-- ======================
vim.keymap.set('n', '<leader>w', '<cmd>w<CR>')
vim.keymap.set('n', '<leader>q', '<cmd>q<CR>')
vim.keymap.set('n', '<leader>o', '<cmd>update<CR><cmd>source %<CR>')

-- placeholder (won't work yet until LSP exists)
vim.keymap.set('n', '<leader>lf', function()
  if vim.lsp.buf.format then
    vim.lsp.buf.format()
  end
end)
