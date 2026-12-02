#!/usr/bin/env bash

set -oue pipefail

dnf5 -y install \
    cmake \
    extra-cmake-modules \
    gcc-c++ \
    git \
    kdecoration-devel \
    kf6-kconfig-devel \
    kf6-kcoreaddons-devel \
    kf6-ki18n-devel \
    kf6-kiconthemes-devel \
    kf6-kio-devel \
    kf6-knotifications-devel \
    kf6-kservice-devel \
    kf6-kwidgetsaddons-devel \
    kf6-kxmlgui-devel \
    libplasma-devel \
    plasma-activities-devel \
    plasma-activities-stats-devel \
    plasma-workspace-devel \
    qt6-qtbase-devel \
    qt6-qtbase-private-devel \
    qt6-qtdeclarative-devel \
    qt6-qtdeclarative-private-devel

git clone --depth 1 --branch v1.0.1 https://github.com/neeeeow/Klassik.git /tmp/klassik
cmake -S /tmp/klassik -B /tmp/klassik/build -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr
cmake --build /tmp/klassik/build --parallel "$(nproc)"
DESTDIR=/out cmake --install /tmp/klassik/build
