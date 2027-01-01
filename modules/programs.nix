# programs.nix (apps and such)

{ config, pkgs, ... }:

{

  programs.firefox.enable = true;

  hardware.opentabletdriver.enable = true;

  environment.systemPackages = with pkgs; [

  vscodium
  orca-slicer
  cheese
  blender
  discord
  localsend
  krita
  qbittorrent
  obsidian
  yazi
  obs-studio

  ];

}
