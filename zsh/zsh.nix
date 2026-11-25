{ config, ... }: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases =
      let
        editor = "nvim";
      in {
        # update nix etc...
        hms = "home-manager switch --flake .#gab";
        upd = "nix flake update .#gab";

        # fast config edit
        homec="${editor}  ./home-manager/home.nix";
        kittyc="${editor} ./home-manager/kitty/kitty.nix";
        zshc="${editor}   ./home-manager/zsh/zsh.nix";

        # git related
        gcl="git clone --depth 1";
        gi="git init";
        ga="git add";
        gc="git commit -m";
        gp="git push";
        gs="git status";

        # linux commands
        ls="exa -la --icons";
        lst="exa -a --icons --tree --git-ignore";
        cp="cp -iv";
        mv="mv -iv";
        rm="rm -iv";
        list-fonts="kitty +list-fonts --psnames";
      };

    history.size = 10000;
    history.path = "${config.xdg.dataHome}/zsh/history";

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "sudo" "web-search" "alias-finder"];
      theme = "simple"; # blinks is also really nice
    };
  };
}
