-- отладчик для <leader>d в Python: extra его вызывает, но сам не ставит
return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "debugpy" } },
  },
}
