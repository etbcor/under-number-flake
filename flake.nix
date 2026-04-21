{
  description = "etbcor's music production flake";

  inputs = {
    # naersk.url = "github:nix-community/naersk/master";
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, utils }:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        # naersk-lib = pkgs.callPackage naersk { };
      in
      {
        bitwig-studio6 = pkgs.callPackage ./pkgs/bitwig-studio6;
        # devShell = with pkgs; mkShell {
        #   buildInputs = [ cargo rustc rustfmt pre-commit rustPackages.clippy ];
        #   RUST_SRC_PATH = rustPlatform.rustLibSrc;
        # };
      }
    );
}
