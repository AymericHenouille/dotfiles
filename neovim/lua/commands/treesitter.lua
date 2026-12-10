local support = require("configs.support")

vim.api.nvim_create_autocmd("FileType", {
  pattern = vim.list_extend(support.treesitters(), { "htmlangular" }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
    vim.bo.indentexpr = "v:lua.require(\"nvim-treesitter\").indentexpr()" -- indentation
  end,
})
