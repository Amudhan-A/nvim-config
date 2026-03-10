return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "pyright", "lua_ls" },
        automatic_installation = true,
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config("pyright",  { capabilities = capabilities })
      vim.lsp.config("lua_ls",   { capabilities = capabilities })
      vim.lsp.config("html",     { capabilities = capabilities })
      vim.lsp.config("cssls",    { capabilities = capabilities })
      vim.lsp.config("ts_ls",    { capabilities = capabilities })
      vim.lsp.config("clangd",   { capabilities = capabilities })
      vim.lsp.enable({ "pyright", "lua_ls", "html", "cssls", "ts_ls", "clangd" })    end,
  },
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "onsails/lspkind.nvim",  -- adds icons
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      local lspkind = require("lspkind")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        window = {
            completion = {
              border = "rounded",
              winhighlight = "Normal:CmpNormal,CursorLine:CmpSel,Search:None",
              scrollbar = true,
            },
            documentation = {
              border = "rounded",
              winhighlight = "Normal:CmpDocNormal",
            },
        },
        formatting = {
                format = lspkind.cmp_format({
                  mode = "symbol_text",   -- shows icon + text
                  maxwidth = 50,
                  ellipsis_char = "...",
                  menu = {
                    nvim_lsp = "[LSP]",
                    luasnip  = "[Snip]",
                    buffer   = "[Buf]",
                    path     = "[Path]",
                  },
                }),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"]      = cmp.mapping.confirm({ select = true }),
          ["<Tab>"]     = cmp.mapping.select_next_item(),
          ["<S-Tab>"]   = cmp.mapping.select_prev_item(),
          ["<C-u>"]     = cmp.mapping.scroll_docs(-4),
          ["<C-d>"]     = cmp.mapping.scroll_docs(4),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })
      vim.api.nvim_set_hl(0, "CmpNormal",    { bg = "#1e1e2e" })
      vim.api.nvim_set_hl(0, "CmpSel",       { bg = "#45475a", fg = "#cdd6f4", bold = true })
      vim.api.nvim_set_hl(0, "CmpDocNormal", { bg = "#181825" })
    end,
  },
}
