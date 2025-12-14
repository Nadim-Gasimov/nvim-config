return {
	{
		"Mofiqul/dracula.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("dracula").setup({
				transparent_bg = true, -- 🔹 Arka planı transparan yapar
				italic_comment = true, -- (isteğe bağlı)
			})
			vim.cmd.colorscheme("dracula")
		end,
	},

	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "dracula",
		},
	},
}
