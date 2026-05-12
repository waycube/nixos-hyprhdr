{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    cmake
    gnumake
    git
    ninja
    pkg-config
    gcc
    ccache

    alsa-lib
    avahi
    flatbuffers
    freetds
    gtk3
    libayatana-appindicator
    firebird
    libftdi1
    libglvnd
    libjpeg_turbo
    libx11
    mariadb-connector-c
    mdns
    mesa
    openssl
    pipewire
    postgresql
    python3
    qt6.qtbase
    qt6.qtserialport
    sdbus-cpp
    systemd
    wayland
  ];

  shellHook = ''
    export CMAKE_BUILD_PARALLEL_LEVEL="$(nproc)"

    echo "HyperHDR dev shell ready. Build flow (from script.sh):"
    echo "  git clone --recursive https://github.com/awawa-dev/HyperHDR.git hyperhdr"
    echo "  cd hyperhdr && mkdir -p build && cd build"
    echo "  cmake -DCMAKE_BUILD_TYPE=Release .."
    echo "  make -j \$(nproc)"
    echo "  cpack   # optional package build"
  '';
}