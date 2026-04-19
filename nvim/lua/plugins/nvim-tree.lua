return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      -- required by nvim-tree
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1

      require("nvim-tree").setup({
        view = {
          width = 35,
          side = "left",
        },
        renderer = {
          group_empty = true,   -- collapse single-child folders
          icons = {
            show = {
              file = true,
              folder = true,
              git = true,
            },
          },
        },
        filters = {
          dotfiles = false,     -- show hidden files
        },
        git = {
          enable = true,        -- show git status in tree
        },
        actions = {
          open_file = {
            quit_on_open = false,
          },
        },
      })

      local map = vim.keymap.set
      map("n", "<leader>e",  "<cmd>NvimTreeToggle<CR>",   { desc = "Toggle file tree" })
      map("n", "<leader>ef", "<cmd>NvimTreeFindFile<CR>", { desc = "Reveal current file in tree" })
    end,
  },
}
