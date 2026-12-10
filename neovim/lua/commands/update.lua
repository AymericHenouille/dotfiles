vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local success, lazy = pcall(require, "lazy")
    if success then
      lazy.update({ show = false })
    end
  end,
})
