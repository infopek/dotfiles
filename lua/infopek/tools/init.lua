-- lua/infopek/tools/init.lua
local M = {}

function M.setup()
	local group = vim.api.nvim_create_augroup("infopekTools", { clear = true })

	-- Typst auto-compile
	local typst_job = nil

	vim.api.nvim_create_autocmd("BufWritePost", {
		group = group,
		pattern = "*.typ",
		callback = function(args)
			local file = vim.api.nvim_buf_get_name(args.buf)
			local pdf = file:gsub("%.typ$", ".pdf")

			if typst_job then
				vim.fn.jobstop(typst_job)
			end

			typst_job = vim.fn.jobstart({ "typst", "compile", file, pdf })
		end,
	})

	-- :Skel command
	vim.api.nvim_create_user_command("Skel", function()
		require("infopek.tools.skeleton").insert()
	end, {})

	-- :TypstPreview command
	vim.api.nvim_create_user_command("TypstPreview", function()
		local file = vim.fn.expand("%")
		local pdf = file:gsub("%.typ$", ".pdf")
		vim.fn.jobstart({ "zathura", pdf })
	end, {})

	require("infopek.tools.cpp_extract").setup()
end

return M
