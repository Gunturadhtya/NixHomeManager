{ config, pkgs, ... }:
{
  programs.waybar = {
    enable = true;

    packages = null;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        module-left = [ "hyprland/workspaces" ];
        module-center = [ "hyprland/window" ];
        module-right = [ "clock" "tray" "custom/notification"];
      }
    }
  }
}
