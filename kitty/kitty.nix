{ config, pkgs, nixgl,  ... }: {
  programs.kitty = {
  package = config.lib.nixGL.wrap pkgs.kitty;
    enable = true;
    font = {
      # name = "Maple Mono NF";
      name = "RobotoMono Nerd Font";
      size = 14;
    };

    settings = {
      # font_features = "Maple Font NF +cv01 +cv02 +cv03 +cv04 +ss01 +ss02 +ss03 +ss04 +ss05";
      disable_ligatures = "cursor";
      include = "~/home-manager/kitty/mellow.conf";
      bold_font = "RobotoMonoNF-SmBd";
      italic_font = "MapleMonoNF-Italic";
      bold_italic_font = "MapleMonoNF-BoldItalic";
      confirm_os_window_close = 0;
      linux_display_server = "x11";
      enable_audio_bell = false;
      window_border_width = 0; 
      window_margin_width = 0;
      window_padding_width = 0;
      macos_thicken_font = 0.75;
      # background_opacity = "0.85";
    };
  };
}
