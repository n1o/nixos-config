{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    zed.url = "github:zed-industries/zed";



    ghostty = {
      url = "github:ghostty-org/ghostty";
    };
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, ghostty, zed, home-manager, ... }:
    {
      nixosConfigurations = {
        my-nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./configuration.nix
            home-manager.nixosModules.home-manager

            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.n1o = ./home.nix;

              # Optionally, use home-manager.extraSpecialArgs to pass
              # arguments to home.nix
            }
		({ pkgs, ... }: {
		  environment.systemPackages = [
		    ghostty.packages.${pkgs.stdenv.hostPlatform.system}.default
		    zed.packages.${pkgs.stdenv.hostPlatform.system}.default
		  ];
		})
          ];
        };
      };
    };
}
