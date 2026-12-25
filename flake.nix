# flake.nix
{
  description = "NixOS with Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # cool music player that zei uses
    drift.url = "github:socatlolmeow/drift";
  };

  outputs = { self, nixpkgs, home-manager, drift, ... }:
    {
      nixosConfigurations.delta = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.noah = import ./home.nix;
          }
	  {
	    environment.systemPackages = [ drift.packages.x86_64-linux.default ];
	  }
        ];
      };
    };
}
