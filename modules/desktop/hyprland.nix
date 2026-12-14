{ config, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    package = pkgs.hyprland;
    withUWSM = false;
    portalPackage = pkgs.xdg-desktop-portal-hyprland;
  };

  programs.dux-shell.enable = true;
}
