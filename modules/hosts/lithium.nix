{ config, inputs, ... }:
let
  targetSystem = "aarch64-darwin";

  sharedSpecialArgs = {
    inherit inputs;
    inherit (config) vars;
  };

  lithiumAspects = with config.flake.modules.darwin; [
    common
    desktop
    disable-hotkeys
    caddy
    fonts
    games
    hammerspoon
    homebrew
    home
    keyboard-layout
    onePassword
    onePasswordSshAgent
    opencode-desktop
    rex
    ollama
    ollama-tailnet-proxy
    postgres
    tailscale
    local-development-proxy
    units
  ];

  lithiumInline = {
    networking.hostName = "lithium";
    networking.computerName = "lithium";
    system.stateVersion = 6;

    home-manager.users.${config.vars.username} = {
      imports = [ config.flake.modules.homeManager.github-read ];
      sops.defaultSopsFile = ../../secrets/lithium.yaml;
    };

    homebrew = {
      brews = [ "nextdns" ];

      casks = [
        "anomalyco/tap/hex"
        "autodesk-fusion"
        "discord"
        "iina"
        "mattermost"
        "microsoft-teams"
        "monologue"
        "plex"
        "prusaslicer"
        "slack"
        "viscosity"
      ];
    };
  };

  lithiumModules = lithiumAspects ++ [ lithiumInline ];
in
{
  flake.darwinConfigurations.lithium = inputs.nix-darwin.lib.darwinSystem {
    system = targetSystem;
    modules = lithiumModules;

    specialArgs = sharedSpecialArgs;
  };
}
