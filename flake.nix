{
  description = "Button daemon file";
  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:doronbehar/nixpkgs/pkg/mpd-touch-screen-gui";

  outputs = { self
  , nixpkgs
  , flake-utils
  }: flake-utils.lib.eachDefaultSystem (system:
  let
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    devShells.default = pkgs.mkShell {
      nativeBuildInputs = pkgs.mpd-touch-screen-gui.nativeBuildInputs ++ [
        pkgs.bear
      ];
      buildInputs = pkgs.mpd-touch-screen-gui.buildInputs ++ [
        #pkgs.wiringpi
      ];
      # Run configure with:
      # `eval ./configure $configureFlags`
      configureFlags = pkgs.mpd-touch-screen-gui.configureFlags ++ [
        "--prefix=$PWD/prefix"
      ];
    };
  });
}
