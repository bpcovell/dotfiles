{ ... }:

{
  imports = [ ../modules/kitty.nix ];

  home = {
    username = "bryan";
    homeDirectory = "/home/bryan";
    stateVersion = "24.05"; # unchanged from your current config
  };
}
