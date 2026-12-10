return {
  "mason-org/mason.nvim",
  name = "mason",
  version = "^2",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    ui = {
      icons = {
        package_installed = "✓",
        package_pending = "➜",
        package_uninstalled = "✗",
      },
    },
  },
  config = function(_, opts)
    local mason_success, mason = pcall(require, "mason")
    local mason_registry_success, mason_registry = pcall(require, "mason-registry")

    if mason_success then
      mason.setup(opts)
    end

    if mason_registry_success then
      mason_registry.update(function()
        mason_registry.refresh()
      end)
    end
  end,
}
