{
  lib,
  config,
  ...
}: {
  options.frontend.enable = lib.mkEnableOption "frontend develop suite";
  config = {
    frontend.enable = lib.mkDefault (false || config.all-langs.enable);
    html.enable = lib.mkIf config.frontend.enable true;
    css.enable = lib.mkIf config.frontend.enable true;
    typescript.enable = lib.mkIf config.frontend.enable true;
    plugins.luasnip = {
      fromLua = lib.mkIf config.frontend.enable [
        {
          paths = [./snippets/frontend];
        }
      ];
    };
    extraConfigLua = ''
      local ls = require("luasnip")
      local ft_with_tags = {
        "typescript",
        "javascript",
        "typescriptreact",
        "javascriptreact",
        "xml",
      }

      for _, ft in ipairs(ft_with_tags) do
        ls.filetype_extend(ft, { "html" })
      end
    '';
  };
}
