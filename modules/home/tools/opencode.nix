{ inputs, ... }:
{
  flake.modules.homeManager.opencode =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
      repo = "${config.home.homeDirectory}/Code/lackac/oc-config";
    in
    {
      home.packages = [
        agents.opencode
        agents.opencode-browse
      ];

      xdg.configFile."opencode".source = config.lib.file.mkOutOfStoreSymlink repo;

      programs.zsh.initContent = ''
        if [[ ''${START_OPENCODE:-} == 1 ]]; then
          unset START_OPENCODE
          autoload -Uz add-zsh-hook

          # Run after direnv's precmd hook and keep the job in this shell for fg.
          _start_opencode() {
            add-zsh-hook -d precmd _start_opencode
            command opencode
            return 0
          }
          add-zsh-hook precmd _start_opencode
        fi
      '';

      home.activation.opencodeDirectory = lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
        if [ ! -f "${repo}/opencode.jsonc" ]; then
          echo "OpenCode config checkout missing: ${repo}" >&2
          exit 1
        fi
      '';
    };
}
