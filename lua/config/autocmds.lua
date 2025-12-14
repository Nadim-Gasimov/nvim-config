-- local on_attach = require("utils.lsp").on_attach
--
-- local last_cursor_group = vim.api.nvim_create_augroup("LastCursorGroup", {})
-- vim.api.nvim_create_autocmd("BufReadPost", {
-- 	group = last_cursor_group,
-- 	callback = function()
-- 		local mark = vim.api.nvim_buf_get_mark(0, '"')
-- 		local lcount = vim.api.nvim_buf_line_count(0)
-- 		if mark[1] > 0 and mark[1] <= lcount then
-- 			pcall(vim.api.nvim_win_set_cursor, 0, mark)
-- 		end
-- 	end,
-- })
--
-- local highlight_yank_group = vim.api.nvim_create_augroup("HighlightYank", {})
-- vim.api.nvim_create_autocmd("TextYankPost", {
-- 	group = highlight_yank_group,
-- 	pattern = "*",
-- 	callback = function()
-- 		vim.hl.on_yank({
-- 			higroup = "IncSearch",
-- 			timeout = 200,
-- 		})
-- 	end,
-- })
--
-- -- Format on save
-- local lsp_fmt_group = vim.api.nvim_create_augroup("FormatOnSaveGroup", {})
-- vim.api.nvim_create_autocmd("BufWritePre", {
-- 	group = lsp_fmt_group,
-- 	callback = function()
-- 		local efm = vim.lsp.get_clients({ name = "efm" })
-- 		if vim.tbl_isempty(efm) then
-- 			return
-- 		end
-- 		vim.lsp.buf.format({ name = "efm", async = true })
-- 	end,
-- })
--
-- local lsp_on_attach_group = vim.api.nvim_create_augroup("LspMappings", {})
-- vim.api.nvim_create_autocmd("LspAttach", {
-- 	group = lsp_on_attach_group,
-- 	callback = on_attach,
-- })


local on_attach = require("utils.lsp").on_attach

local last_cursor_group = vim.api.nvim_create_augroup("LastCursorGroup", {})
vim.api.nvim_create_autocmd("BufReadPost", {
    group = last_cursor_group,
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

local highlight_yank_group = vim.api.nvim_create_augroup("HighlightYank", {})
vim.api.nvim_create_autocmd("TextYankPost", {
    group = highlight_yank_group,
    pattern = "*",
    callback = function()
        vim.hl.on_yank({
            higroup = "IncSearch",
            timeout = 200,
        })
    end,
})

-- Format on save (Genelleştirildi: Sadece EFM değil, tüm LSP formatlayıcıları için çalışır)
local lsp_fmt_group = vim.api.nvim_create_augroup("FormatOnSaveGroup", {})
vim.api.nvim_create_autocmd("BufWritePre", {
    group = lsp_fmt_group,
    callback = function()
        -- Buffer'a bağlı ve formatlamayı destekleyen tüm LSP client'larını bul
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        local has_formatter = false
        for _, client in ipairs(clients) do
            if client.supports_method("textDocument/formatting") then
                has_formatter = true
                break
            end
        end

        -- Eğer formatlamayı destekleyen bir client varsa formatla
        if has_formatter then
            -- Client ismi belirtilmediğinde Neovim, o dile ait en uygun formatlayıcıyı (bu durumda ZLS veya LuaLS) seçer.
            vim.lsp.buf.format({ async = true })
        end
    end,
})

local lsp_on_attach_group = vim.api.nvim_create_augroup("LspMappings", {})
vim.api.nvim_create_autocmd("LspAttach", {
    group = lsp_on_attach_group,
    callback = on_attach,
})
