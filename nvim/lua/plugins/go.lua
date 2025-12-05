return {
  -- Comprehensive Go development plugin
  {
    "ray-x/go.nvim",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup({
        goimport = "gopls", -- goimport command, can be gopls[default] or goimport
        gofmt = "gofumpt", -- gofmt cmd, default: gofmt
        max_line_len = 120,
        tag_transform = false,
        test_dir = "",
        comment_placeholder = "  ",
        lsp_cfg = true, -- false: use your own lspconfig
        lsp_gofumpt = true, -- true: set default gofmt in gopls format to gofumpt
        lsp_on_attach = true, -- use on_attach from go.nvim
        dap_debug = true, -- set to false to disable dap
        dap_debug_keymap = true, -- set keymaps for debug, default true
        dap_debug_gui = true, -- set to true to enable dap gui, highly recommended
        dap_debug_vt = true, -- set to true to enable dap virtual text
        build_tags = "tag1,tag2", -- set default build tags
        textobjects = true, -- enable textobjects, will disable some old features
        test_runner = "go", -- rich go test, support rich output, quick float etc
        run_in_floaterm = false, -- set to true to run in float window.
        -- float term recommend if you use rich go test, if not set it to false can speed up
        lsp_diag_hdlr = true, -- hook lsp diag handler
        lsp_diag_underline = true,
        lsp_diag_virtual_text = { space = 0, prefix = "●" },
        lsp_diag_signs = true,
        lsp_diag_update_in_insert = false,
        lsp_document_formatting = true,
        -- set to false: use null-ls to format
        lsp_inlay_hints = {
          enable = true,
          -- Only show inlay hints for the current line
          only_current_line = false,
          -- Event which triggers a refresh of the inlay hints.
          -- You can make this "CursorMoved" or "CursorMoved,CursorMovedI" but
          -- not that this may cause  higher CPU usage.
          -- This option is only respected when only_current_line and
          -- autoSetHints are both true.
          only_current_line_autocmd = "CursorHold",
          -- whether to show variable name before type hints with the inlay hints or not
          -- default: false
          show_variable_name = true,
          -- prefix for parameter hints
          parameter_hints_prefix = "󰊕 ",
          show_parameter_hints = true,
          -- prefix for all the other hints (type, chaining)
          other_hints_prefix = "=> ",
          -- whether to align to the length of the longest line in the file
          max_len_align = false,
          -- padding from the left if max_len_align is true
          max_len_align_padding = 1,
          -- whether to align to the extreme right or not
          right_align = false,
          -- The color of the hints
          highlight = "Comment",
        },
        gopls_cmd = nil, -- if you need to specify gopls path and cmd, e.g {"/home/user/lsp/gopls", "-logfile","/var/log/gopls.log" }
        gopls_remote_auto = true, -- add -remote=auto to gopls
        fillstruct = "gopls", -- can be nil, use gopls to fill struct, or use gotests to fill tests
        dap_debug_port = 38697, -- can be set to a number, a function or a table of functions
        dap_debug_adapter = "dlv", -- can be set to a custom adapter, e.g. dlv-dap
        -- dap_debug_adapter = "go", -- for debugpy
        dap_debug_config = { -- adapter configs, e.g., dlv-dap
          type = "go",
          name = "Debug",
          request = "launch",
          showLog = false,
          program = "${file}",
          -- console = "integratedTerminal",
        },
        -- dap_debug_config = {
        --   type = "go",
        --   name = "Attach",
        --   mode = "local",
        --   request = "attach",
        -- },
        icons = true, -- setup nvim-web-devicons
        verbose = false, -- output loginf in messages
        log_path = vim.fn.expand("$HOME") .. "/tmp/gonvim.log", -- log to path, set to empty string to disable
      })
    end,
    event = { "CmdlineEnter" },
    ft = { "go", "gomod" },
    build = ':lua require("go.install").update_all_sync()', -- if you need to install/update all binaries
  },

  -- Go debugging support
  {
    "leoluz/nvim-dap-go",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      local dap_go_ok, dap_go = pcall(require, "dap-go")
      if dap_go_ok then
        dap_go.setup({
          -- Additional configurations can be added here
          delve = {
            path = "dlv",
            initialize_timeout_sec = 20,
            port = "${port}",
            args = {},
            build_flags = "",
          },
        })
      end
    end,
    ft = "go",
  },


  -- Optional: GolangCI Lint integration
  {
    "nvim-neotest/neotest-go",
    dependencies = {
      "nvim-neotest/neotest",
      "nvim-neotest/nvim-nio",
    },
    ft = "go",
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-go"),
        },
      })
    end,
  },
}
