{ pkgs, ... }:

let
  rust = pkgs.rust-bin.stable.latest.default.override {
    extensions = [ "rust-src" "rust-analyzer" "clippy" "rustfmt" ];
  };
in
{
  home.packages = [ rust pkgs.pkg-config ];

  home.sessionVariables.CARGO_INSTALL_ROOT = "$HOME/.local";
}
