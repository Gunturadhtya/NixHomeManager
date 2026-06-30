{ config, pkgs, ... }:
{
  home.username = "guntur";
  home.homeDirectory = "/home/guntur";
  home.stateVersion = "26.05";

  imports = [
    ./modules/hyprland.nix
    ./modules/waybar.nix
    ./modules/swaync.nix
  ];

  home.packages = with pkgs; [
    hyprkeys
    jq
  ];
}
