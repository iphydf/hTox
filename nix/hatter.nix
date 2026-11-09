# Hatter and the nixpkgs it's built and tested with. Our fixes are in the
# workspace clone until they're merged.
let
  src = builtins.path {
    name = "hatter";
    path = ../../third_party/hatter;
    filter = path: _: baseNameOf path != ".git" && baseNameOf path != "dist-newstyle"
      && baseNameOf path != "node_modules"
      && path != toString terminal && path != toString browser && path != toString desktop;
  };
  # Its terminal platform, for running the app on a desktop.
  terminal = ../../third_party/hatter/terminal;
  # Its desktop platform, for the desktop app.
  desktop = ../../third_party/hatter/desktop;
  # Its browser platform, with the host's npm packages.
  browser = ../../third_party/hatter/browser;
  sources = import "${src}/npins";
in
{
  inherit src sources terminal desktop;
  pkgs = import sources.nixpkgs { };
  app = pkgs: pkgs.lib.fileset.toSource {
    root = ../.;
    fileset = pkgs.lib.fileset.unions [
      ../htox.cabal
      ../src
      ../test
    ];
  };
}
