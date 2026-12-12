local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
	"neovim/nvim-lspconfig",
	"nvim-treesitter/nvim-treesitter",
	'hrsh7th/nvim-cmp', -- Auto-completion
	'hrsh7th/cmp-nvim-lsp', -- LSP source for nvim-cmp
	'tpope/vim-fugitive',
	{
		'stevearc/conform.nvim',
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		opts = {
			formatters_by_ft = {
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				go = { "goimports", "gofmt" },
				dart = { "dart_format" },
				rust = { "rustfmt" },
			},
			format_on_save = {
				timeout_ms = 2000,
				lsp_fallback = true,
			},
		},
	},
	{
		'junegunn/fzf.vim',
		dependencies = { 'junegunn/fzf' },
		config = function()
			-- Make it appear at the bottom
			vim.g.fzf_layout = { down = '~40%' }
			vim.cmd([[
			function! RgLive(query, fullscreen)
			let command_fmt = 'rg --column --line-number --no-heading --color=always --smart-case -- %s || true'
			let initial_command = printf(command_fmt, shellescape(a:query))
			let reload_command = printf(command_fmt, '{q}')
			let spec = fzf#vim#with_preview({
				\ 'options': ['--phony', '--query', a:query,
				\             '--bind', 'change:reload:'.reload_command,
				\             '--delimiter', ':', '--nth', '4..']
				\ })
				call fzf#vim#grep(initial_command, 1, spec, a:fullscreen)
				endfunction
				command! -nargs=* -bang Rg call RgLive(<q-args>, <bang>0)
				]])

				-- Keymaps
				vim.keymap.set('n', '<leader>ff', ':Files<CR>', { desc = 'Find files' })
				vim.keymap.set('n', '<leader>fg', ':Rg<CR>', { desc = 'Live grep' })
				vim.keymap.set('n', '<leader>fb', ':Buffers<CR>', { desc = 'Find buffers' })
				vim.keymap.set('n', '<leader>fh', ':Helptags<CR>', { desc = 'Help tags' })
			end,
	},
	{
		'stevearc/oil.nvim',
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {
		view_options =	{
			show_hidden = true,
		}},
		-- Optional dependencies
		--  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
		-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
		-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
		lazy = false,
	}
}

-- Setup lazy.nvim
require("lazy").setup({
	spec = plugins,
	checker = { enabled = false },
})

