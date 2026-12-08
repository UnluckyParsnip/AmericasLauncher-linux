{
  description = "Americas Launcher Linux development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = with pkgs; [
          dotnet-sdk_10
          git
          rustup
          cargo-xwin
          clang
          lld
          llvm
          umu-launcher
        ];

        LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath (with pkgs; [
          fontconfig freetype icu libGL libxkbcommon openssl wayland zlib
          libice libsm libx11 libxcursor libxi libxrandr libxrender
        ]);
      };
    };
}
