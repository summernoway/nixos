# entry point for nixos configuration
{
  description = "multihost nixos config for systems at home";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.arceus = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/arceus/configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.summer = import ./hosts/arceus/home.nix;
            backupFileExtension = "backup";
          };
        }
      ];
    };

    nixosConfigurations.mesprit = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./hosts/mesprit/configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.summer = import ./hosts/mesprit/home.nix;
            backupFileExtension = "backup";
          };
        }
      ];
    };
  };
}
