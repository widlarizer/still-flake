{
  description = "Freeze the screen of a Wayland compositor until a provided command exits";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        packages.default = pkgs.stdenv.mkDerivation rec {
          pname = "still";
          version = "0.0.8";

          src = pkgs.fetchurl {
            url = "https://github.com/faergeek/still/releases/download/v${version}/${pname}-${version}.tar.xz";
            sha256 = "2e9ec1d49e6972a19601928c551620b713012b508976f20d77e3233168bbf1cf";
          };

          nativeBuildInputs = with pkgs; [
            meson
            ninja
            pkg-config
            scdoc
            wayland-scanner
          ];

          buildInputs = with pkgs; [
            pixman
            wayland
            wayland-protocols
          ];

          meta = with pkgs.lib; {
            description = "Freeze the screen of a Wayland compositor until a provided command exits";
            homepage = "https://github.com/faergeek/still";
            license = licenses.mit;
            platforms = platforms.linux;
          };
        };
      }
    );
}
