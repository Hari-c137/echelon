{
  description = "Echelon";
  outputs = {
    amane,
    nixpkgs,
    nixos-generators,
    recomplauncher,
    nix-cachyos-kernel,
    luciole,
    rust-overlay,
    home-manager,
    ...
  } @ inputs: let
    system = "x86_64-linux";
  in {
    buildiso = nixos-generators.nixosGenerate {
      specialArgs = {inherit inputs;};
      system = "x86_64-linux";
      modules = [
        ./hosts/skynet/configuration.nix
        home-manager.nixosModules.home-manager
      ];
      format = "iso";
    };
    nixosConfigurations.skynet = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {inherit inputs;};
      modules = [
        (
          {...}: {
            nixpkgs.overlays = [
              rust-overlay.overlays.default
              nix-cachyos-kernel.overlays.pinned
              inputs.niri-flake.overlays.niri
            ];
          }
        )
        ./hosts/skynet/configuration.nix
        (
          {pkgs, ...}: {
            environment.systemPackages = with pkgs; [
              (rust-bin.stable.latest.default.override {
                targets = ["wasm32-unknown-unknown"];
              })
            ];
          }
        )
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            users.x137 = import ./cfg/home.nix;
            extraSpecialArgs = {
              inherit inputs system;
            };
          };
        }
      ];
    };
  };
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # ewm = {
    #   url = "https://codeberg.org/ezemtsov/ewm/archive/master.tar.gz";
    # };
    amane = {
      url = "github:MystiaFin/amane";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-cachyos-kernel = {
      url = "github:xddxdd/nix-cachyos-kernel/release";
    };
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole = {
      url = "github:noctalia-dev/luciole";
    };
    wakatime-ls = {
      url = "github:mrnossiom/wakatime-ls";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    recomplauncher = {
      url = "github:elripalda/RecompLauncher";
    };
    noctalia-v5 = {
      url = "github:noctalia-dev/noctalia-shell/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium = {
      url = "github:FKouhai/helium2nix/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
