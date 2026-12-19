{ inputs, ... }:
{
  flake.modules.homeManager.cli-tools =
    { pkgs, ... }:
    let
      leaf = inputs.leaf.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      home.packages = with pkgs; [
        btop
        doggo
        duf
        gdu
        ncdu
        fd
        jq
        just
        leaf
        ripgrep
        sad
        yt-dlp
        yq-go

        gnupg
        gnumake

        bc
        gcal
        ipcalc
        watch

        nix-output-monitor
        nix-init
        nix-melt
        nix-tree

        imagemagick
        pngpaste

        awscli2
        croc
        gogcli
        hunspell
      ];
    };
}
