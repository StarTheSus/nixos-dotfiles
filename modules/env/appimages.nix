{ pkgs, ... }:

{
  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        # Most programs will not need these packages.
        # pkgs.icu
        # pkgs.libxcrypt-legacy
        # pkgs.python312
        pkgs.libdecor # For goo engine (blender fork)
      ];
    };
  };
}
