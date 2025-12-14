local capabilities = require("cmp_nvim_lsp").default_capabilities()
local on_attach = require("utils.lsp").on_attach

vim.lsp.config("lua_ls", {
	on_attach = on_attach,
	capabilities = capabilities,
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			workspace = {
				library = {
					-- vim.fn.expand("$VIMRUNTIME/lua"),
					-- vim.fn.expand("$XDG_CONFIG_HOME") .. "/nvim/lua",
					vim.env.VIMRUNTIME,
					vim.fn.stdpath("config") .. "/lua",
				},
				checkThirdParty = false,
			},
			telemetry = { enable = false },
		},
	},
})
vim.lsp.enable("lua_ls")

-- ====================================================================
-- 2. ZIG LANGUAGE SERVER (zls) -- Artık vim.lsp.config() kullanılıyor.
-- ====================================================================
vim.lsp.config("zls", {
	-- Auto-completion yeteneklerini ayarla
	capabilities = capabilities,
	-- Tutarlılık için on_attach ekleniyor
	on_attach = on_attach,
	-- ZLS, Zig projeleri için genellikle varsayılan olarak doğru çalışır
	settings = {},
})
vim.lsp.enable("zls")
-- EFM LSP (genel formatlayıcı / linter)
local luacheck = require("efmls-configs.linters.luacheck")
local stylua = require("efmls-configs.formatters.stylua")

local clang_format = {
	formatCommand = "clang-format -style='{BasedOnStyle: LLVM, BreakBeforeBraces: Allman, IndentWidth: 4, TabWidth: 4, UseTab: Never}'",
	formatStdin = true,
}

local gcc_lint = {
	lintCommand = "gcc -fsyntax-only -Wall -Wextra -Werror -x c -",
	lintStdin = true,
	lintFormats = { "%f:%l:%c: %m" },
}

vim.lsp.config("efm", {
	on_attach = on_attach,
	capabilities = capabilities,
	cmd = { "efm-langserver" }, -- efm-langserver'ın sistemde kurulu olduğundan emin ol
	filetypes = { "lua", "c", "cpp" },
	init_options = {
		documentFormatting = true,
		documentRangeFormatting = true,
		hover = true,
		documentSymbol = true,
		codeAction = true,
		completion = true,
	},
	settings = {
		rootMarkers = { ".git/" },
		languages = {
			lua = { luacheck, stylua },
			c = { clang_format, gcc_lint },
			cpp = { clang_format, gcc_lint },
		},
	},
})
vim.lsp.enable("efm")

vim.lsp.config("gopls", {
	on_attach = on_attach,
	capabilities = capabilities,
	settings = {
		gopls = {
			analyses = {
				unusedparams = true,
				unreachable = true,
			},
			staticcheck = true,
			gofumpt = true, -- gofmt benzeri ama daha tutarlı biçimlendirme
		},
	},
})
vim.lsp.enable("gopls")

-- vim.lsp.config("clangd", {
--     on_attach = on_attach,
--     capabilities = capabilities,
--     cmd = { "clangd" },
--     settings = {
--         clangd = {
--             fallbackFlags = { "-std=c11" },  -- istəsən dəyişdirə bilərsən
--         },
--     },
-- })
--
-- vim.lsp.enable("clangd")

