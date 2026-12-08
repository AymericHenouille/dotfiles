local lsp_loader = require("features.lsp_loader")

---@type LanguageConfig
return {
  treesitters = { "kotlin" },
  lspservers = { "kotlin_language_server" },
  handlers = {
    ["kotlin_language_server"] = lsp_loader.handler_with_options({

    }),
  },
}
