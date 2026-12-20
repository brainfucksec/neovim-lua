-----------------------------------------------------------
-- General Neovim settings and configuration
-----------------------------------------------------------

-- Default options are not included
-- See: https://neovim.io/doc/user/vim_diff.html
-- [2] Defaults - *nvim-defaults*

-----------------------------------------------------------
-- General
-----------------------------------------------------------
vim.opt.mouse = 'a'                       -- Enable mouse support
vim.opt.clipboard = 'unnamedplus'         -- Copy/paste to system clipboard
vim.opt.swapfile = false                  -- Don't use swapfile
vim.opt.completeopt = 'menuone,noinsert,noselect'  -- Autocomplete options

-----------------------------------------------------------
-- UI settings
-----------------------------------------------------------
vim.opt.cursorline = true         -- Highlight current line
vim.opt.cursorlineopt = "number"  -- Highlight current line number
vim.opt.number = true             -- Show line number
vim.opt.showmatch = true          -- Highlight matching parenthesis
vim.opt.foldmethod = 'marker'     -- Enable folding (default 'foldmarker')
vim.opt.colorcolumn = '80'        -- Line lenght marker at 80 columns
vim.opt.splitright = true         -- Vertical split to the right
vim.opt.splitbelow = true         -- Horizontal split to the bottom
vim.opt.ignorecase = true         -- Ignore case letters when search
vim.opt.smartcase = true          -- Ignore lowercase for the whole pattern
vim.opt.linebreak = true          -- Wrap on word boundary
vim.opt.termguicolors = true      -- Enable 24-bit RGB colors
vim.opt.laststatus = 3            -- Set global statusline
vim.opt.cmdheight=2               -- Cmd line height
vim.opt.winborder= 'rounded'      -- Enable borders on floating window

-----------------------------------------------------------
-- Tabs, indent
-----------------------------------------------------------
vim.opt.expandtab = true        -- Use spaces instead of tabs
vim.opt.tabstop = 4             -- Number of spaces for a tab
vim.opt.softtabstop = 4         -- Number of spaces for a tab when editing
vim.opt.shiftwidth = 4          -- Number of spaces when autoindent
vim.opt.smartindent = true      -- Autoindent new lines

-----------------------------------------------------------
-- Memory, CPU
-----------------------------------------------------------
vim.opt.hidden = true           -- Enable background buffers
vim.opt.history = 100           -- Remember N lines in history
vim.opt.lazyredraw = true       -- Faster scrolling
vim.opt.synmaxcol = 240         -- Max column for syntax highlight
vim.opt.updatetime = 250        -- ms to wait for trigger an event

-----------------------------------------------------------
-- Startup
-----------------------------------------------------------
-- Disable nvim intro
vim.opt.shortmess:append "sI"

-- Disable builtin plugins
local disabled_built_ins = {
   "2html_plugin",
   "getscript",
   "getscriptPlugin",
   "gzip",
   "logipat",
   "netrw",
   "netrwPlugin",
   "netrwSettings",
   "netrwFileHandlers",
   "matchit",
   "tar",
   "tarPlugin",
   "rrhelper",
   "spellfile_plugin",
   "vimball",
   "vimballPlugin",
   "zip",
   "zipPlugin",
   "tutor",
   "rplugin",
   "synmenu",
   "optwin",
   "compiler",
   "bugreport",
   "ftplugin",
}

for _, plugin in pairs(disabled_built_ins) do
   vim.g["loaded_" .. plugin] = 1
end

-- Enable new UI (ui2)
require('vim._core.ui2').enable({})
