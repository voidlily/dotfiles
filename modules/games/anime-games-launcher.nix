{ inputs, ... }:

{
  flake-file.inputs = {
    anime-games-launcher = {
      url = "github:an-anime-team/anime-games-launcher";
      inputs.nixpkgs.autoFollow = false;
      inputs.rust-overlay.inputs.nixpkgs.autoFollow = false;
    };
  };

  den.default.nixos.imports = [
    inputs.anime-games-launcher.nixosModules.anime-games-launcher
  ];

  den.aspects.anime-games-launcher = {
    nixos = {
      programs.anime-games-launcher.enable = true;
    };
  };
}
