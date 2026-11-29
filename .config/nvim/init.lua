vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0

vim.opt.number = true

-- Configure and enable C/C++ language server (built-in Neovim 0.12 API)
vim.lsp.config("clangd", {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp" },
  root_markers = { "compile_commands.json", ".git" },
})
vim.lsp.enable("clangd")

vim.pack.add({
  "https://github.com/windwp/nvim-autopairs",
})

require("nvim-autopairs").setup({})
