{
  description = "dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      lib = nixpkgs.lib;

      # Shared across hosts. GUI-only modules live in the host files.
      commonModules = [
        ./modules/bash.nix
        ./modules/direnv.nix
        ./modules/git.nix
        ./modules/nvim.nix
        ./modules/starship.nix
      ];

      mkHome = extraModules:
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = commonModules ++ extraModules;
        };
    in
    {
      homeConfigurations = {
        zbook = mkHome [ ./hosts/zbook.nix ];
      };

      nixosConfigurations = {
        optiplex = lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/optiplex
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;

                users.bryan = {
                  imports = commonModules;
                  home = {
                    username = "bryan";
                    homeDirectory = "/home/bryan";
                    stateVersion = "25.05"; # pin once, never bump
                  };
                };
              };
            }
          ];
        };
      };
    };
}
