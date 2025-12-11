-- lua/plugins/copilot.lua
return {
  -- GitHub Copilot plugin
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      suggestion = { enabled = false, auto_trigger = false },
      panel = { enabled = false },
    },
  },
  -- blink.cmp plugin with Copilot integration
  {
    "saghen/blink.cmp",
    dependencies = {
      {
        "fang2hou/blink-copilot",
        opts = {
          max_completions = 3,
          max_attempts = 4,
          kind_name = "Copilot",
          kind_icon = " ",
          debounce = 200,
          auto_refresh = {
            backward = true,
            forward = true,
          },
        },
      },
    },
    opts = {
      sources = {
        default = { "lsp", "path", "snippets", "buffer", "copilot" },
        providers = {
          copilot = {
            name = "copilot",
            module = "blink-copilot",
            score_offset = 100,
            async = true,
          },
        },
      },
      appearance = {
        kind_icons = {
          Copilot = "",
          Text = "󰉿",
          Method = "󰊕",
          Function = "󰊕",
          Constructor = "󰒓",
          Field = "󰜢",
          Variable = "󰆦",
          Property = "󰖷",
          Class = "󱡠",
          Interface = "󱡠",
          Struct = "󱡠",
          Module = "󰅩",
          Unit = "󰪚",
          Value = "󰦨",
          Enum = "󰦨",
          EnumMember = "󰦨",
          Keyword = "󰻾",
          Constant = "󰏿",
        },
      },
    },
  },
}
