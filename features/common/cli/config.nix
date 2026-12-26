{
  config,
  pkgs,
  ...
}:
let
  fzfFiles = "fd --type f --hidden --exclude '.*/'";
in
{
  imports = [ ./zsh-patina.nix ];

  programs = {
    rclone.enable = true;
    bat.enable = true;
    git = {
      enable = true;
      settings = {
        user = {
          name = "m-tky";
          email = "takuya.mukai@gmail.com";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
        core.editor = "vim";
        diff.colorMoved = "default";
        alias = {
          lg = "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)' --all";
          l = "log --oneline --graph --decorate --all";
        };
        core.pager = "delta --side-by-side";
        interactive.diffFilter = "delta --color-only";
        delta = {
          navigate = true;
          light = false;
        };
      };
    };
    lazygit = {
      enable = true;
      settings = {
        theme = {
          "241" = [ "#bf68d9" ];
          activeBorderColor = [
            "#8ebd6b"
            "bold"
          ];
          inactiveBorderColor = [ "#535965" ];
          searchingActiveBorderColor = [
            "#8ebd6b"
            "bold"
          ];
          optionsTextColor = [ "#4fa6ed" ];
          selectedLineBgColor = [ "#323641" ];
          cherryPickedCommitFgColor = [ "#4fa6ed" ];
          cherryPickedCommitBgColor = [ "#bf68d9" ];
          markedBaseCommitFgColor = [ "#4fa6ed" ];
          markedBaseCommitBgColor = [ "#e2b86b" ];
          unstagedChangesColor = [ "#e55561" ];
          defaultFgColor = [ "#a0a8b7" ];
        };
        gui.nerdFontsVersion = "3";
        git = {
          allBranchesLogCmds = [
            "git log --graph --color=always --abbrev-commit --pretty=format:'%C(#bf68d9)%h%Creset %C(#e2b86b)%d%Creset %C(#a0a8b7 bold)%s%Creset %C(#535965)- %an (%cr)%Creset' --"
          ];
          branchLogCmd = "git log --graph --color=always --abbrev-commit --pretty=format:'%C(#bf68d9)%h%Creset %C(#e2b86b)%d%Creset %C(#a0a8b7 bold)%s%Creset %C(#535965)- %an (%cr)%Creset' {{branchName}} --";
          diffRenderers = [
            {
              colorArg = "always";
              command = "delta --dark --paging=never --side-by-side --line-numbers --hyperlinks --hyperlinks-file-link-format=\"lazygit-edit://{path}:{line}\"";
            }
          ];
          log.showWholeGraph = true;
          disableMerging = false;
          disableRebasing = false;
        };
      };
    };
    zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
    fzf = {
      enable = true;
      enableZshIntegration = true;
      # 通常の fzf
      defaultCommand = fzfFiles;

      # Ctrl+T でファイル検索
      fileWidget.command = fzfFiles;

      # Alt+C でディレクトリ移動
      changeDirWidget.command = "fd --type d --exclude '.*/'";
    };
    bottom.enable = true;
    eza = {
      enable = true;
      enableZshIntegration = true;
      icons = "auto";
      colors = "auto";
      git = true;
    };
    fd.enable = true;
    yazi = {
      enable = true;
      enableZshIntegration = true;
      plugins = {
        git = pkgs.yaziPlugins.git;
        full-border = pkgs.yaziPlugins.full-border;
      };
      settings.plugin.prepend_fetchers = [
        {
          url = "*";
          name = "*";
          run = "git";
          group = "git";
        }
        {
          url = "*";
          name = "*/";
          run = "git";
          group = "git";
        }
      ];
      initLua = ../../../assets/yazi/init.lua;
    };
    zellij = {
      enable = true;
      settings = {
        pane_frames = false;
        theme = "nightfox";
        themes = {
          onedarkpro = {
            fg = "#abb2bf";
            bg = "#282c34";
            black = "#282c34";
            red = "#e06c75";
            green = "#98c379";
            yellow = "#e5c07b";
            blue = "#61afef";
            magenta = "#c678dd";
            cyan = "#56b6c2";
            white = "#abb2bf";
            orange = "#d19a66";
          };
          onedarkpro-darker = {
            fg = "#a0a8b7";
            bg = "#1f2329";
            black = "#1f2329";
            red = "#e55561";
            green = "#8ebd6b";
            yellow = "#e2b86b";
            blue = "#4fa6ed";
            magenta = "#bf68d9";
            cyan = "#48b0bd";
            white = "#a0a8b7";
            orange = "#cc9057";
          };
          nightfox = {
            bg = "#2b3b51";
            fg = "#cdcecf";
            red = "#c94f6d";
            green = "#81b29a";
            blue = "#719cd6";
            yellow = "#dbc074";
            magenta = "#9d79d6";
            orange = "#f4a261";
            cyan = "#63cdcf";
            black = "#29394f";
            white = "#aeafb0";
          };
        };
      };
    };
    starship = {
      enable = true;
      enableZshIntegration = true;
    };
    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
    };
    zsh = {
      enable = true;
      autosuggestion.enable = true;
      dotDir = "${config.xdg.configHome}/zsh";
      # Avoid running compaudit for every shell.  It is costly with the many
      # completion directories exposed through the Nix profile.
      completionInit = "autoload -Uz compinit && compinit -C";
      history = {
        size = 1000;
        path = "${config.xdg.dataHome}/zsh/history";
        save = 1000;
      };
      shellAliases = {
        win11-viewer = "virt-viewer --connect qemu:///system --domain-name \"win11\"";
        grep = "grep --color=auto";
        ei = "eza -G --icons --git --group-directories-first --sort=type";
        ea = "eza -G -a --icons --git --group-directories-first --sort=type";
        ee = "eza -G -aahl --icons --git --group-directories-first --sort=type";
        ls = "ei";
        la = "ea";
        ll = "ee";
        l = "clear && ls";
      };
      plugins = [
        {
          name = "zsh-completions";
          src = pkgs.zsh-completions;
        }
        {
          name = "zsh-history-substring-search";
          src = pkgs.zsh-history-substring-search;
        }
      ];
      initContent = ''
        mkipynb() {
          local filename="''${1:-new}"

          [[ "$filename" == *.ipynb ]] || filename="''${filename}.ipynb"

          printf '%s\n' \
            '{"cells":[],"metadata":{},"nbformat":4,"nbformat_minor":5}' \
            > "$filename"
        }

        hms() {
          local host=$(hostname | cut -d. -f1)
          home-manager switch --flake "/home/user/.config/home-manager/#$(whoami)@$host"
        }

        zstyle ':completion:*' matcher-list 'm:{[:lower:]}={[:upper:]} r:|[._-]=** r:|=**' 'l:|=* r:|=*'
        zstyle ':completion:*' menu select=1
        if [ -x /usr/bin/dircolors ]; then
            eval "$(dircolors -b)"
        fi
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        setopt autocd extendedglob nomatch notify
        unsetopt beep
        function y() {
          local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
          yazi "$@" --cwd-file="$tmp"
          if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
            builtin cd -- "$cwd"
          fi
          rm -f -- "$tmp"
        }
        if [[ "$TOGGLETERM_IS_ACTIVE" != "1" ]]; then
          bindkey -v
        fi
        bindkey -M vicmd 'k' history-substring-search-up
        bindkey -M vicmd 'j' history-substring-search-down
      '';
    };
  };

  home = {
    sessionVariables = {
      BUN_OPTIONS = "--use-system-ca";
      NODE_USE_SYSTEM_CA = "1";
      BROWSER = "firefox";
      EDITOR = "vim";
      TERMINAL = "kitty";
      TESSDATA_PREFIX = "${pkgs.tesseract}/share/tessdata";
      GDK_BACKEND = "wayland";
    };
    sessionPath = [
      "${config.home.homeDirectory}/.local/share/pi-node/current/bin"
      "${config.home.homeDirectory}/.local/bin"
      "${config.home.homeDirectory}/.cache/.bun/bin"
    ];
  };

}
