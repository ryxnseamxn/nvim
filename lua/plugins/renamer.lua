return {
  {
    "filipdutescu/renamer.nvim",
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = {
      {
        "<leader>rn",
        function()
          require("renamer").rename()
        end,
        mode = { "n", "v" },
        desc = "Rename symbol",
      },
      {
        "<F2>",
        function()
          require("renamer").rename()
        end,
        mode = { "i" },
        desc = "Rename symbol",
      },
    },
  },
}
