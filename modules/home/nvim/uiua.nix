{
  pkgs,
  lib,
  ...
}: {
  programs.nvf.settings.vim = {
    lazy.plugins = {
      "uiua.vim" = {
        package = pkgs.vimUtils.buildVimPlugin {
          pname = "uiua.vim";
          version = "0-unstable-2026-01-29";
          src = pkgs.fetchFromGitHub {
            owner = "Apeiros-46B";
            repo = "uiua.vim";
            rev = "5071e4a22fd2952617ae995cd3fab737c77753ae";
            hash = "sha256-ppTyUS1MZbmZavluI61SsnbzyMrZNEpjVpPrunFFK84=";
          };
        };
        ft = ["uiua"];
        after = ''
          vim.g.uiua_format_on_save = false
        '';
      };
    };
    filetype.extension.ua = "uiua";
    lsp.servers.uiua = {
      cmd = lib.mkDefault ["uiua" "lsp"];
      filetypes = ["uiua"];
      root_markers = ["main.ua" ".fmt.ua" ".git"];
    };
  };
}
