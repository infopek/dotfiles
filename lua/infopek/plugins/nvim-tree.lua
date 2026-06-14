return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<C-n>", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
    { "<leader>e", "<cmd>NvimTreeFocus<CR>", desc = "Focus file explorer" },
  },
  init = function()
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function(data)
        local directory = data.file
        if vim.fn.isdirectory(directory) == 0 then
          return
        end

        vim.cmd.cd(vim.fn.fnameescape(directory))
        require("nvim-tree.api").tree.open()
      end,
    })
  end,
  config = function()
    local nvimtree = require("nvim-tree")

    nvimtree.setup({
      hijack_directories = {
        auto_open = false,
      },
      sync_root_with_cwd = true,
      respect_buf_cwd = false,
      update_focused_file = {
        enable = true,
        update_root = false,
      },
      view = {
        side = "left",
        width = 35,
        preserve_window_proportions = true,
      },
      actions = {
        open_file = {
          quit_on_open = false,
          resize_window = true,
        },
      },
      renderer = {
        highlight_opened_files = "all",
      },
      git = { enable = false },
      tab = {
        sync = {
          open = false,
          close = false,
          ignore = {},
        },
      },
    })
  end,
}
