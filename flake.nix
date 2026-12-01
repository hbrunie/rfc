{
  description = "Dev environment for building the RFC Sphinx docs";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      pythonEnv = pkgs.python3.withPackages (ps: with ps; [
        sphinx
        sphinxcontrib-spelling
        sphinx-rtd-theme
      ]);
    in
    {
      packages.${system}.default = pkgs.buildEnv {
        name = "rfc-docs-env";
        paths = [
          pythonEnv
          pkgs.hunspell
          pkgs.hunspellDicts.en_US
        ];
      };

      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          pythonEnv
          pkgs.hunspell
          pkgs.hunspellDicts.en_US
        ];
      };
    };
}
