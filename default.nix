{
  pkgs ? import <nixpkgs> { },
}:
pkgs.mkShell {
  packages = with pkgs; [
    nixfmt-rfc-style
    rustup
    flutter
  ];
  CARGO_HOME="~/.cargo/bin";
  shellHook = ''
    export PATH="$PATH:$CARGO_HOME"
  '';
}
