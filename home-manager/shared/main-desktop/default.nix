{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Applications
    slack
    vlc

    keymapp

    # Development
    datagrip
    webstorm
    rider
    clion
    vscode-fhs
    bruno-appimage
    bruno-cli

    # video
    obs-studio
    v4l-utils

    streamcontroller

    bubblewrap
    quickemu

    bambu-studio-appimage
  ];
}
