{ ... }:
{
  perSystem =
    { ... }:
    {
      treefmt = {
        projectRootFile = "flake.nix";
        settings.global.excludes = [ ".tack/default.nix" ];
        programs.nixfmt.enable = true;
      };
    };
}
