return {
  {
    "seblyng/roslyn.nvim",
    enabled = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        roslyn_ls = {
          enabled = false,
        },
        omnisharp = {
          cmd = {
            vim.fn.stdpath("data") .. "/mason/packages/omnisharp/OmniSharp",
            "-z",
            "--hostPID",
            tostring(vim.fn.getpid()),
            "DotNet:enablePackageRestore=false",
            "--encoding",
            "utf-8",
            "--languageserver",
          },
          cmd_env = {
            PATH = (vim.env.PATH or "") .. ":/opt/homebrew/bin",
          },
          enable_editorconfig_support = true,
          enable_import_completion = true,
          organize_imports_on_format = true,
          settings = {
            MsBuild = {
              LoadProjectsOnDemand = true,
            },
            RoslynExtensionsOptions = {
              AnalyzeOpenDocumentsOnly = true,
            },
          },
        },
      },
    },
  },
}
