{ pkgs, ... }: {
  home.packages = with pkgs; [
    gnome-tweaks
    # Terminal
    zsh
    fd
    eza
    neovim
    tldr
    vim
    zsh
    # Development tools
    bun
    git
    gcc
    ripgrep
    gnumake
    nodejs
    postman
    eyedropper
    ungoogled-chromium
    # Productivity and utilities
    obsidian
    fragments # Torrenting
    share-preview # Preview URLs metadata 
    gnome-obfuscate # Censure sensitive information in screenshots
    foliate # Ebook reader  
    libreoffice-qt # Office suite with Qt integration
  ];
}
