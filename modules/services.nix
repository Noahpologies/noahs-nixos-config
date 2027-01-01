# packages for tools or support, yknow services. Realistically I don't need half of these anymore but whatever
{ config, pkgs, ... }:

{

  networking.firewall.allowedTCPPorts = [ 19132 ];
  networking.firewall.allowedUDPPorts = [ 19132 ];

  services.udisks2.enable = true;
  services.gvfs.enable = true;
  programs.nix-ld.enable = true;

  #fingerprint
  services.fprintd.enable = true;
  security.pam.services.login.fprintAuth = false;
  security.pam.services.sudo.fprintAuth = true;
  security.pam.services.sddm.fprintAuth = false;
  security.pam.services.swaylock.fprintAuth = true;

  security.polkit.enable = true;

  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  environment.systemPackages = with pkgs; [
    sdl3.lib
    htop
    hyprshot
    fuse
    appimage-run
    ffmpeg
    zip
    unzip
    jdk17
    pciutils # lspci
    usbutils # lsusb
    alsa-utils # aplay, alsamixer
    pulseaudio # pactl
    alsa-ucm-conf
    iw
    tree-sitter
    gcc
    gnumake
    git
    wget
    brightnessctl
    polkit_gnome
  ];

}
