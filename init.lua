---------------------------------------------
-- Lua nvim config for extensible features --
---------------------------------------------

--[[ GENERAL SETTINGS ]]--

-- Color Scheme --
vim.o.background = "dark"
vim.o.termguicolors = true
vim.cmd( "colorscheme gruvbox" )
vim.g.syntax = false    -- NOTE: Leave off when using treesitter?

-- leader key --
-- NOTE: Must happen before plugins (or wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- tab and cursor behavior --
vim.bo.autoindent = true
vim.bo.smartindent = true
vim.bo.expandtab = true
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.shiftwidth = 4

-- line numbers --
vim.wo.number = true
vim.wo.relativenumber = true
vim.wo.numberwidth = 4

-- searching --
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = true
vim.o.incsearch = true

-- wrapping and text --
vim.wo.wrap = false
vim.wo.linebreak = true
vim.wo.breakindent = true

-- Cursor and Movement --
vim.wo.cursorline = true
vim.wo.scrolloff = 15
vim.wo.sidescrolloff = 8

-- Window Split Behavior --
vim.o.splitbelow = true
vim.o.splitright = true

-- Visual Helpers --
vim.wo.signcolumn = "yes"
vim.wo.list = false
vim.opt.listchars = {
    tab =       ">> ",
    trail =     ".",
    nbsp =      "␣"
}

-- command-line and completion --
vim.opt.completeopt = { "menu", "menuone", "noselect" }
vim.o.wildmenu = true
vim.o.wildmode = "longest:full,full"
vim.o.showcmd = true
vim.o.showmode = false

-- Clipboard and Mouse --
vim.opt.clipboard = "unnamedplus"
vim.o.mouse = "a"

-- Undo, Files, and Update --
vim.g.encoding = 'utf-8'
vim.bo.undofile = true
vim.o.updatetime = 250

-- Number of events to keep --
vim.g.history = 100



--[[ PLUGIN MANAGER ]]--

-- bootstrap lazy.nvim --
local lazypath = vim.fn.stdpath( "data" ) .. "/lazy/lazy.nvim"

if not ( vim.uv or vim.loop ).fs_stat( lazypath ) then

  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system( { "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath } )
  
  if vim.v.shell_error ~= 0 then
  
    vim.api.nvim_echo(
		{
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, 
		true, 
		{}	
	)
		
    vim.fn.getchar()
	
    os.exit( 1 )
	
  end
  
end
vim.opt.rtp:prepend( lazypath )


-- lazy.nvim plugin setup --
require( "lazy" ).setup(
	{
		---- plugins here ----
		spec = { 
		
		    -- gruvbox color theme --
		    { 
			"ellisonleao/gruvbox.nvim",

			priority = 1000 , 
			config = true, 
			opts = ...
		    },

			-- Treesitter --
			{
				"nvim-treesitter/nvim-treesitter",

				build = ":TSUpdate",

				opts = {
					ensure_installed = { 
                        'asm',
                        'bash', 
                        'c', 
                        'cpp', 
                        'c_sharp',
                        'diff', 
                        'lua', 
                        'luadoc', 
                        'make',
                        'python',
                        'sql',
                        'vim', 
                        'vimdoc' 
                    },
					auto_install = true,
					highlight = { enable = true },
					indent = { enable = false },
				},
			}, 

            -- Telescope --
            {
                "nvim-telescope/telescope.nvim",
                
                event = "VimEnter",
                branch = "master",

                dependencies = {
                    "nvim-lua/plenary.nvim",
                },
            },

            -- LuaLine --
            {
                "nvim-lualine/lualine.nvim",

                dependencies = {
                    "nvim-tree/nvim-web-devicons",
                },

                options = {
                    icons_enabled = true,
                    theme = "gruvbox-material",
                }
            },

            -- yazi file manager --
            {
                "mikavilpas/yazi.nvim",

                event = VeryLazy,
                keys = {
                    {
                        '<leader>y',
                        '<cmd>Yazi<cr>',
                        desc = 'Open [Y]azi at current file'
                    },
                    {
                        '<leader>yd',
                        '<cmd>Yazi cwd<cr>',
                        desc = 'Open [Y]azi in working [D]irectory'
                    },
                },
                --@type YaziConfig
                opts = {
                    -- if you want to open yazi instead of netrw
                    open_for_directories = false,
                    keymaps = { show_help = '<f1>' }
                },
            },

		},
		

		---- settings here ----
        --
        -- colorscheme for installing plugins
        install = { colorscheme = { "retrobox" } },

		-- automatically check for updates
		checker = { enabled = true },
	}
)


--[[ PLUGIN KEYMAPS ]]--

-- Lazy --
vim.keymap.set( 'n', '<leader>l', function() vim.cmd( 'Lazy' ) end, {} )

-- Telescope --
local builtin = require 'telescope.builtin'
vim.keymap.set( 'n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' } )
vim.keymap.set( 'n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' } )
vim.keymap.set( 'n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' } )
vim.keymap.set( 'n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' } )
vim.keymap.set( 'n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' } )
vim.keymap.set( 'n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' } )
vim.keymap.set( 'n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' } )
vim.keymap.set( 'n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' } )
vim.keymap.set( 'n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' } )
vim.keymap.set( 'n', '<leader>sb', builtin.buffers, { desc = '[S]earch existing [B]uffers' } )
vim.keymap.set( 'n', '<leader>st', builtin.treesitter, { desc = '[S]earch [T]reesitter Queries' } )


--[[ PLUGIN SETUP ]]--
require( 'lualine' ).setup()
require( 'yazi' ).setup()
