require("nvchad.configs.lspconfig").defaults()

local servers = {
  html = {},
  cssls = {},

  qmlls = {},

  -- TypeScript / JavaScript
  vtsls = {
    settings = {
      typescript = {
        updateImportsOnPaste = true,
        suggest = {
          completeFunctionCalls = true,
        },
        inlayHints = {
          enumMemberValues = { enabled = true },
          functionLikeReturnTypes = { enabled = true },
          parameterNames = { enabled = "all" },
        },
      },
      javascript = {
        updateImportsOnPaste = true,
        suggest = {
          completeFunctionCalls = true,
        },
      },
    },
  },
}

vim.lsp.enable(vim.tbl_keys(servers))

-- read :h vim.lsp.config for changing options of lsp servers
