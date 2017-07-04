From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: partition-manager build error
Date: Tue, 04 Jul 2017 09:22:46 +0000
Message-ID: <27110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27110
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
installing ‘partitionmanager-3.0.1’
these derivations will be built:
  /nix/store/dwsbx5pk9y48hhxvgjr8sfz9av1nvs65-partitionmanager-3.0.1.drv
building path(s) ‘/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1’
unpacking sources
unpacking source archive /nix/store/qivxf0whffivx9amfdx5sb1gc4v6ggj3-partitionmanager-3.0.1.tar.xz
source root is partitionmanager-3.0.1
setting SOURCE_DATE_EPOCH to timestamp 1483617713 of file partitionmanager-3.0.1/doc/uk/usermanual.docbook
patching sources
configuring
qmake: File exists
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/include -DCMAKE_INSTALL_LIBDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib -DCMAKE_INSTALL_PREFIX=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1 -DBUILD_TESTING=OFF -DKDE_INSTALL_EXECROOTDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1 -DKDE_INSTALL_BINDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share -DKDE_INSTALL_DATADIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/man -DKDE_INSTALL_INFODIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/etc -DKDE_INSTALL_CONFDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib/qt-5.9/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib/qt-5.9/plugins -DKDE_INSTALL_QMLDIR=/nix/store/ir1366gqnlzg33wkhvlykyrnb59icdkk-partitionmanager-3.0.1/lib/qt-5.9/qml 
-- The C compiler identification is GNU 5.4.0
-- The CXX compiler identification is GNU 5.4.0
-- Check for working C compiler: /nix/store/3k978nnp7ppjim34di40vwz5f95rsxhw-gcc-wrapper-5.4.0/bin/gcc
-- Check for working C compiler: /nix/store/3k978nnp7ppjim34di40vwz5f95rsxhw-gcc-wrapper-5.4.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/3k978nnp7ppjim34di40vwz5f95rsxhw-gcc-wrapper-5.4.0/bin/g++
-- Check for working CXX compiler: /nix/store/3k978nnp7ppjim34di40vwz5f95rsxhw-gcc-wrapper-5.4.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Found KF5Config: /nix/store/l9gnz4xr0q0cyq5d21gy9sg1vprg0fcr-kconfig-5.34.0-dev/lib/cmake/KF5Config/KF5ConfigConfig.cmake (found version "5.34.0") 
-- Found KF5ConfigWidgets: /nix/store/iiv6w6damljmc7bywmd6c7qal76lpv35-kconfigwidgets-5.34.0-dev/lib/cmake/KF5ConfigWidgets/KF5ConfigWidgetsConfig.cmake (found version "5.34.0") 
-- Found KF5CoreAddons: /nix/store/4wrrwy68lhii6xa7ym0wa87f2d6smfnz-kcoreaddons-5.34.0-dev/lib/cmake/KF5CoreAddons/KF5CoreAddonsConfig.cmake (found version "5.34.0") 
CMake Warning at /nix/store/yk2v9qp15989i9pnb7bmik9y3fbly8kk-extra-cmake-modules-5.34.0/share/ECM/find-modules/FindKF5.cmake:74 (find_package):
  Could not find a package configuration file provided by "KF5Crash"
  (requested version 5.23) with any of the following names:

    KF5CrashConfig.cmake
    kf5crash-config.cmake

  Add the installation prefix of "KF5Crash" to CMAKE_PREFIX_PATH or set
  "KF5Crash_DIR" to a directory containing one of the above files.  If
  "KF5Crash" provides a separate development package or SDK, be sure it has
  been installed.
Call Stack (most recent call first):
  CMakeLists.txt:49 (find_package)


-- Could NOT find KF5Crash: found neither KF5CrashConfig.cmake nor kf5crash-config.cmake 
-- Found KF5DocTools: /nix/store/ja1r1xhj9ciq14kc1qd9ahian5b3hp31-kdoctools-5.34.0-dev/lib/cmake/KF5DocTools/KF5DocToolsConfig.cmake (found version "5.34.0") 
-- Found Gettext: /nix/store/ysflspvb6b6yd25h6qhvkizwyc6mgabm-gettext-0.19.8/bin/msgmerge (found version "0.19.8") 
-- Found PythonInterp: /nix/store/frnm6ahmm6kzlh7sqrn09hdkkfyy9q39-python-2.7.13/bin/python (found version "2.7.13") 
-- Found KF5I18n: /nix/store/3m57d822fjkbpn96751yjyzbj16i57w6-ki18n-5.34.0-dev/lib/cmake/KF5I18n/KF5I18nConfig.cmake (found version "5.34.0") 
-- Found KF5IconThemes: /nix/store/bpvaxhs6lnz8fbp6361hv77bxvwnip7s-kiconthemes-5.34.0-dev/lib/cmake/KF5IconThemes/KF5IconThemesConfig.cmake (found version "5.34.0") 
-- Found KF5JobWidgets: /nix/store/3qwp25zfh54x3y3p8n0jqniff51jikz6-kjobwidgets-5.34.0-dev/lib/cmake/KF5JobWidgets/KF5JobWidgetsConfig.cmake (found version "5.34.0") 
-- Found KF5KIO: /nix/store/5mjpvp5r86arpz92bq4yl2dkldbsldr9-kio-5.34.0-dev/lib/cmake/KF5KIO/KF5KIOConfig.cmake (found version "5.34.0") 
-- Found KF5Service: /nix/store/v1cbmpy1h91jilrax9w43a0n79lq3hkc-kservice-5.34.0-dev/lib/cmake/KF5Service/KF5ServiceConfig.cmake (found version "5.34.0") 
-- Found KF5XmlGui: /nix/store/ymbvyfr55swrpbxzpfh3r0w51z3kl5vk-kxmlgui-5.34.0-dev/lib/cmake/KF5XmlGui/KF5XmlGuiConfig.cmake (found version "5.34.0") 
-- Found KF5WidgetsAddons: /nix/store/cqadnikl4g8h61jlw4s39mfrfa8a8kwh-kwidgetsaddons-5.34.0-dev/lib/cmake/KF5WidgetsAddons/KF5WidgetsAddonsConfig.cmake (found version "5.34.0") 
CMake Error at /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/FindPackageHandleStandardArgs.cmake:137 (message):
  Could NOT find KF5 (missing: Crash) (found suitable version "5.34.0",
  minimum required is "5.23")
Call Stack (most recent call first):
  /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/share/cmake-3.8/Modules/FindPackageHandleStandardArgs.cmake:377 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/yk2v9qp15989i9pnb7bmik9y3fbly8kk-extra-cmake-modules-5.34.0/share/ECM/find-modules/FindKF5.cmake:110 (find_package_handle_standard_args)
  CMakeLists.txt:49 (find_package)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-partitionmanager-3.0.1.drv-0/partitionmanager-3.0.1/build/CMakeFiles/CMakeOutput.log".
builder for ‘/nix/store/dwsbx5pk9y48hhxvgjr8sfz9av1nvs65-partitionmanager-3.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/dwsbx5pk9y48hhxvgjr8sfz9av1nvs65-partitionmanager-3.0.1.drv’ failed
```


### Steps to reproduce
`nix-env -iA nixpkgs.partition-manager`


## Technical details

* System: (NixOS: `17.03.1458.057f89b934 (Gorilla)`)
* Nix version: (`nix-env (Nix) 1.11.11`)
* Nixpkgs version: (`17.03.1462.72c9ed78d0`)
* Sandboxing enabled: (`false`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27110
