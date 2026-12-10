{
  description = "Jekyll site development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          ruby
          bundler
          chromium
          # Build dependencies for native gem extensions.
          gcc
          gnumake
          pkg-config
          libyaml
          libxml2
          libxslt
          openssl
          zlib
        ];
      };
    };
}
