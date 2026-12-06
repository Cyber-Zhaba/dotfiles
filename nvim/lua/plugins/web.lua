-- HTML/CSS: в LazyVim нет готового extra, подключаем серверы напрямую
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {},
        cssls = {},
        -- аббревиатуры Emmet в HTML и JSX: div.card>ul>li*3
        emmet_language_server = {
          filetypes = { "html", "css", "scss", "javascriptreact", "typescriptreact" },
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, { "html", "css", "scss" })
    end,
  },
}
