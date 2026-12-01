{ inputs, ... }:
{
  flake.modules.homeManager.agents =
    { pkgs, ... }:
    {
      home.packages =
        with pkgs;
        [
          gemini-cli
        ]
        ++ [
          inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.claude-code
          inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.docker-sbx
          inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.antigravity-cli
        ];
    };
}
