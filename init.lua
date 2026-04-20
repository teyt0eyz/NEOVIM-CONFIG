-- BASIC SETTING
vim.g.mapleader = " "

vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"                 --Enable mouse support
vim.opt.clipboard = "unnamedplus"   --Sync system clipboard
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true


-- PLUGIN MANAGEMENT
vim.cmd([[
call plug#begin('~/.config/nvim/plugged')
Plug 'folke/tokyonight.nvim'
Plug 'neoclide/coc.nvim',{'branch':'release'}
Plug 'jiangmiao/auto-pairs'
call plug#end()
]])

vim.cmd([[syntax on]])
vim.cmd([[filetype plugin indent on]])


-- KEY MAPPINGS
local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

keymap("n", "<leader>w", ":w<CR>", opts)       -- Space + w to write
keymap("n", "<leader>q", ":q<CR>", opts)       -- Space + q to quit
keymap("n", "<leader>e", ":Lex 30<CR>", opts)  -- Toggle File Explorer

keymap("n", "<Tab>", ":bnext<CR>", opts)       -- Tab (Next)
keymap("n", "<S-Tab>", ":bprevious<CR>", opts) -- Shift Tab (Previous)

keymap("v", "<BS>", "d", opts)      -- Delete selection with Backspace
keymap("v", "<Del>", "d", opts)     -- Delete selection with Delete


-- COLOR SCHEME
local status,_ = pcall(vim.cmd, "colorscheme tokyonight-storm")
if not status then
	vim.cmd("colorscheme industry")

end


-- AUTOCOMPLETE
function _G.check_back_space()
        local col = vim.fn.col('.') - 1
        return col == 0 or vim.fn.getline('.'):sub(col, col):match('%s') ~= nil
end

local coc_opts = {silent = true, noremap = true, expr = true , replace_keycodes = false}
vim.keymap.set("i", "<TAB>", 'coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "<TAB>" : coc#refresh()', coc_opts)
vim.keymap.set("i","<S-TAB>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], coc_opts)




