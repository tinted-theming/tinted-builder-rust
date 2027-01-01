{
  description = "tinted-builder development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      perSystem =
        {
          pkgs,
          system,
          ...
        }:
        let
          overlays = [ (import inputs.rust-overlay) ];
          pkgs = import inputs.nixpkgs {
            inherit system overlays;
          };
          rustToolchain = pkgs.rust-bin.stable.latest.default;
        in
        {
          devShells.default = pkgs.mkShell {
            buildInputs = [
              rustToolchain
              pkgs.alejandra
              pkgs.cargo-about
              pkgs.cargo-audit
              pkgs.cargo-chef
              pkgs.cargo-deny
              pkgs.cargo-msrv
              pkgs.just
            ];
          };
          packages.default =
            let
              manifest = pkgs.lib.importTOML ./tinted-builder-rust/Cargo.toml;
            in
            pkgs.rustPlatform.buildRustPackage (finalAttrs: {
              pname = manifest.package.name;
              inherit (manifest.package) version;
              src = pkgs.lib.cleanSource ./.;
              cargoLock.lockFile = ./Cargo.lock;
              # we have to disable tests because nix is in a network sandbox
              doCheck = false;
            });
        };
    };
}
