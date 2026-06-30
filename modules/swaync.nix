{ config, pkgs, ... }:
{
  services.swaync = {
    enable = true;
    
    packages = null;

    settings = {
      positionX = "right";
      positionY = "top";
      control-center-width = 500;
      control-center-height = 600;
    };
  };
}
