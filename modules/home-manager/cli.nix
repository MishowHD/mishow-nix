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
  programs.starship = {
    enable = true;
    settings.profiles.transient = "$character";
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
      print -P "\n%F{4}it's %D{%A, %B %d} %F{3}Linux $(uname -r)%f"

      # TEMP: zsh transient prompt backport, remove once released: https://github.com/starship/starship/pull/7935
      autoload -Uz add-zle-hook-widget
      starship_zle-line-finish() {
        [[ $CONTEXT == start && -n $BUFFER ]] || return 0
        local -a starship_args=(
          --terminal-width="$COLUMNS" --keymap="''${KEYMAP:-}"
          --status="''${STARSHIP_CMD_STATUS:-0}" --pipestatus="''${STARSHIP_PIPE_STATUS[*]:-}"
          --cmd-duration="''${STARSHIP_DURATION:-0}" --jobs="''${STARSHIP_JOBS_COUNT:-0}"
        )
        local PROMPT='$(starship_transient_prompt_func "''${starship_args[@]}")' RPROMPT='''
        zle .reset-prompt
        zle -R
      }
      starship_transient_prompt_func() {
        local transient
        transient="$(starship prompt --profile transient "$@")"
        print -rn -- "''${transient#$'\n'}"
      }
      enable_transience() {
        add-zle-hook-widget line-finish starship_zle-line-finish
      }
      disable_transience() {
        add-zle-hook-widget -d line-finish starship_zle-line-finish
      }
      enable_transience
    '';
  };
}
