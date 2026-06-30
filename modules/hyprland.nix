{ config, pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    
    package = null;

    settings = {
      monitor = ",preferred,auto,1";

      general = {
        layout = "scrolling";
      };

      exec-once = [
        "waybar"
        "swaync"
      ];

      "$mainMod" = "SUPER";

      bind = [
        "$mainMod, Return, exec, kitty"
        "$mainMod, SPACE, exec, wofi --show drun"
        "$mainMod, Q, killactive,"
        "$mainMod, M, exit,"

        "$mainMod, right, layoutmsg, move +col"
        "$mainMod, left, layoutmsg, move -col"
        "$mainMod SHIFT, right, layoutmsg, swapcol r"
        "$mainMod SHIFT, left, layoutmsg, swapcol l"

        "$mainMod, slash, exec, hyprkeys -b | wofi --dmenu --prompt 'Keybinds'"
      ];
    };
  };
}
