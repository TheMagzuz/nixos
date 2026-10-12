{
  inputs,
  pkgs,
  lib,
  ...
}: {
  programs.nvf.settings.vim = {
    treesitter.grammars = builtins.filter lib.isDerivation (map (x: x.value) (lib.attrsToList pkgs.vimPlugins.nvim-treesitter.builtGrammars));
    lsp = {
      enable = true;
      formatOnSave = true;
      mappings = {
        goToDefinition = "gd";
        goToDeclaration = "gD";
        listImplementations = "gi";
        openDiagnosticFloat = "gl";
      };
      lspSignature.enable = true;
      lightbulb.enable = true;
      otter-nvim.enable = true;
      trouble.enable = true;
      servers = {
        nixd.init_options = let
          flake = ''(builtins.getFlake "${inputs.self}")'';
        in {
          nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
          nixos.expr = "${flake}.nixosConfigurations.vulpes.options";
        };
        tinymist.on_attach = lib.mkForce (lib.mkLuaInline ''
          function(client, bufnr)
            vim.keymap.set("n", "<localleader>tp", function()
              client:exec_cmd({
                title = "pin",
                command = "tinymist.pinMain",
                arguments = { vim.api.nvim_buf_get_name(0) },
                }, { bufnr = bufnr })
            end, { desc = "[T]inymist [P]in", noremap = true })

            vim.keymap.set("n", "<localleader>tu", function()
                client:exec_cmd({
                    title = "unpin",
                    command = "tinymist.pinMain",
                    arguments = { vim.v.null },
                }, { bufnr = bufnr })
              end, { desc = "[T]inymist [U]npin", noremap = true })
            end
        '');
      };
    };
    languages = {
      enableTreesitter = true;
      enableFormat = true;
      nix = {
        enable = true;
        lsp = {
          servers = ["nixd"];
        };
        extraDiagnostics = {
          enable = true;
          types = ["statix"];
        };
      };
      rust = {
        enable = true;
        lsp.enable = false;
        extensions = {
          crates-nvim.enable = true;
          rustaceanvim = {
            enable = true;
            setupOpts = {
              server = {
                cmd = [
                  (lib.getExe
                    pkgs.rust-analyzer)
                ];
                on_attach = lib.mkLuaInline ''
                  function(client, bufnr)
                      default_on_attach(client, bufnr)
                      local opts = { noremap=true, silent=true, buffer = bufnr }

                      vim.keymap.set("n", "<localleader>rr", ":RustLsp runnables<CR>", opts)
                      vim.keymap.set("n", "<localleader>rp", ":RustLsp parentModule<CR>", opts)
                      vim.keymap.set("n", "<localleader>rm", ":RustLsp expandMacro<CR>", opts)
                      vim.keymap.set("n", "<localleader>rc", ":RustLsp openCargo<CR>", opts)
                      vim.keymap.set("n", "<localleader>rd", ":RustLsp openDocs<CR>", opts)
                      vim.keymap.set("n", "<localleader>re", ":RustLsp renderDiagnostic<CR>", opts)
                      vim.keymap.set("n", "K", ":RustLsp hover actions<CR>", {silent=true, buffer=bufnr})
                      vim.keymap.set("n", "<leader>la", function() vim.cmd.RustLsp("codeAction") end, {silent=true, buffer=bufnr})
                  end
                '';
              };
            };
          };
        };
      };
      typescript = {
        enable = true;
        extraDiagnostics.enable = true;
      };
      tsx = {
        enable = true;
        extraDiagnostics.enable = true;
      };
      svelte = {
        enable = true;
        extraDiagnostics.enable = true;
      };
      lua.enable = true;
      haskell = {
        enable = true;
        lsp.enable = false;
        extensions.haskell-tools = {
          enable = true;
          setupOpts.hls.cmd = ["haskell-language-server" "--lsp"];
        };
      };
      assembly.enable = true;
      csharp = {
        enable = true;
        extensions.roslyn-nvim.enable = true;
        lsp.servers = ["roslyn-ls"];
      };
      python = {
        enable = true;
        lsp.servers = ["pyright"];
      };
      html.enable = true;
      typst.enable = true;
      nu.enable = true;
      java.enable = true;
    };
    autocomplete.nvim-cmp = {
      enable = true;
      mappings = {
        next = "<c-n>";
        previous = "<c-p>";
      };
    };
    extraPlugins = {
      emmet-vim = {
        package = pkgs.vimPlugins.emmet-vim;
      };

      lean-nvim = {
        package = pkgs.vimPlugins.lean-nvim;
        setup = ''
          require('lean').setup{ mappings = true }
        '';
      };
    };
    # HACK: indentexpr is currently broken in C# files, so just disable it
    # See https://github.com/NotAShelf/nvf/issues/1339
    autocmds = [
      {
        event = ["BufEnter"];
        pattern = ["*.cs"];
        command = "setlocal indentexpr=\"\"";
      }
    ];
  };
}
