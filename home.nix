{ config, pkgs, ... }:

{
  # TODO please change the username & home directory to your own
  home.username = "n1o";
  home.homeDirectory = "/home/n1o";

  # link the configuration file in current directory to the specified location in home directory
  # home.file.".config/i3/wallpaper.jpg".source = ./wallpaper.jpg;

  # link all files in `./scripts` to `~/.config/i3/scripts`
  # home.file.".config/i3/scripts" = {
  #   source = ./scripts;
  #   recursive = true;   # link recursively
  #   executable = true;  # make all files executable
  # };

  # encode the file content in nix configuration file directly
  # home.file.".xxx".text = ''
  #     xxx
  # '';


  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    # here is some command line tools I use frequently
    # feel free to add your own or remove some of them
	  pkgs.brave
	  pkgs.bitwarden-desktop
	  pkgs.devenv
	  pkgs.nodejs_24


  ];

  # basic configuration of git, please change to your own
  programs.git = {
    enable = true;
    userName = "n1o";
    userEmail = "marek.barak@protonmail.com";
  };


  programs.zsh = {
    enable = true;
  };

  # This value determines the home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update home Manager without changing this value. See
  # the home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.05";
}
