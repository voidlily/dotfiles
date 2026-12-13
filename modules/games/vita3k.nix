{
  ...
}:

{
  den.aspects.vita3k = {
    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = [
          pkgs.vita3k
        ];
      };
  };
}
