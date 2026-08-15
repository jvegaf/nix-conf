{
  config,
  lib,
  pkgs,
  ...
}:

{
  # Developer-focused Home Manager configuration

  # Import desktop profile (prefer development-friendly environments)
  imports = [
    # Recommended for development
    # ../profiles/gnome.nix
    ../../home/profiles/base.nix
    ../../home/profiles/hyprland.nix # Popular with developers
    # ../profiles/niri.nix
  ];

  # User information
  home = {
    username = "th3g3ntl3man";
    homeDirectory = "/home/th3g3ntl3man";
    stateVersion = "26.05";
  };

  # Programs configuration
  programs = {
    # Let Home Manager manage itself
    home-manager.enable = true;

    kitty.enable = true;
    alacritty.enable = true;

    # Enhanced Git configuration for development
    git = {
      enable = true;

      settings = {
        user.name = "Jose Vega";
        user.email = "josevega234@gmail.com";

        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
        core.editor = "nvim";
        merge.tool = "nvim ";
        diff.tool = "nvim -d";

        # Better diff and merge
        diff.algorithm = "patience";
        merge.conflictstyle = "diff3";

        # Signing commits (uncomment and configure)
        # commit.gpgsign = true;
        # user.signingkey = "YOUR_GPG_KEY_ID";
      };

      aliases = {
        st = "status";
        co = "checkout";
        br = "branch";
        ci = "commit";
        lg = "log --oneline --graph --decorate --all";
        unstage = "reset HEAD --";
        last = "log -1 HEAD";
        visual = "!gitk";
      };
    };

    # Advanced shell configuration for development
    # bash = {
    #   enable = true;
    #
    #   shellAliases = {
    #     # Enhanced listing
    #     ll = "eza -l --git";
    #     la = "eza -la --git";
    #     tree = "eza --tree --git-ignore";
    #
    #     # Navigation
    #     ".." = "cd ..";
    #     "..." = "cd ../..";
    #     "...." = "cd ../../..";
    #
    #     # NixOS development
    #     rebuild = "sudo nixos-rebuild switch --flake .";
    #     rebuild-test = "sudo nixos-rebuild test --flake .";
    #     update = "nix flake update";
    #     develop = "nix develop";
    #
    #     # Development shortcuts
    #     code = "code .";
    #     serve = "python3 -m http.server 8000";
    #     ports = "ss -tuln";
    #
    #     # Docker shortcuts (if docker is enabled)
    #     dps = "docker ps";
    #     di = "docker images";
    #     dex = "docker exec -it";
    #
    #     # Git shortcuts
    #     g = "git";
    #     gs = "git status";
    #     ga = "git add";
    #     gc = "git commit";
    #     gp = "git push";
    #     gl = "git log --oneline -10";
    #   };
    #
    #   bashrcExtra = ''
    #     # Development-focused prompt with git info
    #     parse_git_branch() {
    #       git branch 2> /dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/(\1)/'
    #     }
    #     export PS1="\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\[\033[01;31m\]\$(parse_git_branch)\[\033[00m\]\$ "
    #
    #     # History settings optimized for development
    #     export HISTSIZE=50000
    #     export HISTFILESIZE=100000
    #     export HISTCONTROL=ignoredups:erasedups
    #     shopt -s histappend
    #
    #     # Development environment variables
    #     export EDITOR="nvim"
    #     export VISUAL="nvim"
    #
    #     # Node.js settings
    #     export NODE_OPTIONS="--max-old-space-size=8192"
    #
    #     # Python settings
    #     export PYTHONDONTWRITEBYTECODE=1
    #
    #     # Go settings
    #     export GOPATH="$HOME/go"
    #     export PATH="$PATH:$GOPATH/bin"
    #
    #     # Rust settings
    #     export PATH="$PATH:$HOME/.cargo/bin"
    #   '';
    #
    #   historyControl = [
    #     "ignoredups"
    #     "erasedups"
    #   ];
    #   historySize = 50000;
    #   historyFileSize = 100000;
    # };
    # # Enhanced command line tools
    # eza = {
    #   enable = true;
    #   # aliases = {
    #   #   ls = "eza --git";
    #   #   ll = "eza -l --git";
    #   #   la = "eza -la --git";
    #   #   tree = "eza --tree --git-ignore";
    #   # };
    # };
    #
    # bat = {
    #   enable = true;
    #   config = {
    #     theme = "TwoDark";
    #     pager = "less -FR";
    #   };
    # };
    #
    # fd.enable = true;
    # ripgrep.enable = true;
    #
    # # System monitoring
    # htop.enable = true;
    # btop.enable = true;
    #
    # # Directory navigation
    # zoxide.enable = true;
    #
    # # Fuzzy finder for development
    # fzf = {
    #   enable = true;
    #   defaultCommand = "fd --type f";
    #   defaultOptions = [
    #     "--height 40%"
    #     "--border"
    #   ];
    # };
    #
    # # Modern ls alternative
    # # lsd = {
    # #   enable = true;
    # #   settings = {
    # #     date = "relative";
    # #     ignore-globs = [
    # #       ".git"
    # #       ".hg"
    # #     ];
    # #   };
    # # };
    #
    # SSH with development-friendly settings
    ssh = {
      enable = true;

      matchBlocks = {
        "github.com" = {
          hostname = "github.com";
          user = "jvegaf";
          identityFile = "~/.ssh/jvegaf_ed25519";
        };

        # "gitlab.com" = {
        #   hostname = "gitlab.com";
        #   user = "git";
        #   # identityFile = "~/.ssh/id_ed25519";
        # };
        #
        # "dev-server" = {
        #   hostname = "dev.example.com";
        #   user = "developer";
        #   port = 22;
        #   # identityFile = "~/.ssh/id_ed25519";
        # };
      };
    };

    # GPG for signing commits
    gpg = {
      enable = false;
    };
  };

  # Development applications and tools
  # home.packages = with pkgs; [
  # ];

  # Development-friendly XDG directories
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Pictures";
      videos = "${config.home.homeDirectory}/Videos";
    };
  };

  # Development environment variables
  # home.sessionVariables = {
  #   EDITOR = "nvim";
  #   VISUAL = "nvim";
  #   BROWSER = "firefox";
  #   TERMINAL = "kitty";
  #
  #   # Development paths
  #   PROJECTS_DIR = "${config.home.homeDirectory}/Code";
  #
  #   # Language-specific variables
  #   NODE_OPTIONS = "--max-old-space-size=8192";
  #   PYTHONDONTWRITEBYTECODE = "1";
  #
  #   # History settings
  #   HISTCONTROL = "ignoredups:erasedups";
  #   HISTSIZE = "50000";
  #   HISTFILESIZE = "100000";
  # };

  # Create common development directories
  home.file = {
    "Code/.keep".text = "";
    "Scripts/.keep".text = "";
    # ".config/Code/User/settings.json" = lib.mkIf (builtins.pathExists ./vscode-settings.json) {
    #   source = ./vscode-settings.json;
    # };
  };

  # Services for development
  services = {
    # GPG agent for signing commits
    # gpg-agent = {
    #   enable = false;
    #   enableSshSupport = true;
    #   defaultCacheTtl = 86400; # 24 hours
    #   maxCacheTtl = 86400;
    # };
  };
}
