{
  lib,
  config,
  ...
}: {
  options = {
    completion.blink-cmp.enable = lib.mkEnableOption "blink-cmp";
    completion.mini-completion.enable = lib.mkEnableOption "mini-completion";
  };
  config = {
    completion.blink-cmp.enable = lib.mkDefault (!config.completion.mini-completion.enable);
    plugins.mini-completion = lib.optionalAttrs config.completion.mini-completion.enable {
      enable = true;
    };
    plugins.blink-cmp = lib.optionalAttrs config.completion.blink-cmp.enable {
      enable = true;
      settings = {
        snippets = {
          preset = "luasnip";
        };
        keymap = {
          preset = "default";
          "<Tab>" = [
            (
              lib.nixvim.mkRaw ''
                function()
                  local ls = require("luasnip")
                  if ls.expandable() then
                    vim.schedule(function ()
                      ls.expand()
                    end)
                    return true
                  end
                  return false
                end
              ''
            )
            "accept"
            "fallback"
          ];
          "<C-j>" = ["snippet_forward" "fallback"];
          "<C-k>" = ["snippet_backward" "fallback"];
          "<S-k>" = ["scroll_documentation_up" "fallback"];
          "<S-j>" = ["scroll_documentation_down" "fallback"];
        };
        completion = {
          trigger = {
            show_on_keyword = true;
            show_on_trigger_character = true;
            show_on_backspace_in_keyword = true;
          };
          keyword.range = "full";
          menu = {
            auto_show = true;
            auto_show_delay_ms = 0;
            border = "rounded";
            draw.treesitter = ["lsp"];
          };
          documentation = {
            window.border = "rounded";
            auto_show = true;
          };
          list.selection = {
            preselect = true;
            auto_insert = true;
          };
        };
        signature = {
          enabled = true;
          window.border = "single";
        };
        appearance = {
          nerd_font_variant = "mono";
        };
        sources = {
          default = [
            "lsp"
            "snippets"
            "path"
            "buffer"
          ];
          providers = {
            lsp = {
              fallbacks = [];
              min_keyword_length = 0;
              score_offset = 100;
            };
            snippets = {
              min_keyword_length = 1;
              score_offset = 80;
            };
            path = {
              min_keyword_length = 0;
              score_offset = 50;
            };
            buffer = {
              min_keyword_length = 4;
              score_offset = 10;
              opts = {
                get_bufnrs = lib.nixvim.mkRaw ''
                  function()
                    return vim.api.nvim_list_bufs()
                  end
                '';
              };
            };
          };
        };
      };
    };
  };
}
