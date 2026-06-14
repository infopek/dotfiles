return {
	"echasnovski/mini.pick",
	version = false,
	config = function()
		local pick = require("mini.pick")

		pick.setup()

		pick.registry.files = function(local_opts)
			local_opts = local_opts or {}
			local git_root = vim.fs.find(".git", { upward = true, path = vim.fn.getcwd() })[1]

			if local_opts.tool == nil and git_root ~= nil then
				local_opts.tool = "git"
			end

			return pick.builtin.files(local_opts)
		end
	end,
}
