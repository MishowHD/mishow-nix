{ ... }:

{
  programs.bat.enable = true;
  programs.eza.enable = true;
  programs.zoxide = {
    enable = true;
    options = [
      "--cmd cd"
    ];
  };
  programs.oh-my-posh = {
    enable = true;

    settings = {
      final_space = true;

      transient_prompt = {
        foreground = "green";
        template = "<b>❯</b> ";
      };

      blocks = [
        {
          type = "prompt";
          alignment = "left";
          newline = true;
          segments = [
            {
              type = "path";
              foreground = "cyan";
              template = "{{ .Path }}";
              options = {
                style = "folder";
              };
            }
            {
              type = "git";
              foreground = "magenta";
            }
            {
              type = "nix-shell";
              foreground = "blue";
            }
          ];
        }
        {
          type = "prompt";
          alignment = "left";
          newline = true;
          segments = [
            {
              type = "text";
              foreground = "green";
              template = "<b>❯</b>";
            }
          ];
        }
      ];
    };
  };

  programs.fzf = {
    enable = true;
    defaultOptions = [
      "--style minimal"
      "--color 16"
      "--layout=reverse"
      "--height 40%"
    ];
    historyWidget.options = [
      "--style minimal"
      "--color 16"
      "--info inline"
      "--no-preview"
    ];
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      c = "clear";
      v = "$EDITOR";
      cat = "bat --style=plain";

      l = "eza --icons=always";
      ls = "eza --icons=always";
      la = "eza -al --icons=always";
      ll = "eza -l --icons=always";
      lt = "eza -a --tree --level=2 --icons=always";

      g = "git";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git log --oneline --graph --decorate";
      gd = "git diff";

      k = "kubectl";
      kx = "kubectx";

      oo = "opencode";
      # Nix & NixOS
      nd = "nix develop -c $SHELL";
      ndu = "nix flake update --commit-lock-file && nix develop -c $SHELL";
      nrs = "nixos-rebuild switch --flake /home/mishow/.config/nixos --sudo";
      nru = "nix flake update --commit-lock-file --flake /home/mishow/.config/nixos && nixos-rebuild switch --flake /home/mishow/.config/nixos --sudo";
      nrt = "nixos-rebuild test --flake /home/mishow/.config/nixos --sudo";
      ngl = "nixos-rebuild list-generations";
    };

    sessionVariables = {
      EDITOR = "nvim";
      BROWSER = "firefox";
      MANPAGER = "bat -l man -p";
    };

    initContent = ''
      print -P "\n%F{4}it's %D{%A, %B %d} %F{3}Linux $(uname -r)%f\n"
    '';
  };
}
