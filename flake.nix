{
  description = "Dendritic Nix configuration for all hosts";

  nixConfig = {
    extra-substituters = [
      "https://nixos-raspberrypi.cachix.org"
      "https://cache.numtide.com"
    ];
    extra-trusted-public-keys = [
      "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  outputs =
    { self }:
    let
      inputs = (import ./.tack) // {
        inherit self;
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-darwin"
      ];

      imports = [
        inputs.flake-parts.flakeModules.modules
        inputs.treefmt-nix.flakeModule
        (inputs.import-tree ./modules)
      ];

      flake.lib.nixpkgsRev = inputs.nixpkgs.rev;

      perSystem =
        { system, ... }:
        {
          _module.args.pkgs = inputs.nixpkgs.legacyPackages.${system};
        };
    };
}
