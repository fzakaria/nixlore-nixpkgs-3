From: "KingRocco21" <KingRocco21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: basalt-monado
Date: Sat, 26 Dec 2026 03:47:55 +0000
Message-ID: <607493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607493
X-GitHub-Login: KingRocco21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Attempt to build basalt-monado

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358544747

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/if0xmpar7pdi6jxkcg1iw5jp3paab9bq-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/doc/basalt -DCMAKE_INSTALL_INFODIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/lib -DCMAKE_STRIP=/nix/store/9cdv6s03if7r6yklyydn36hqjljg4f0p-binutils-wrapper-2.46.1/bin/strip -DCMAKE_RANLIB=/nix/store/9cdv6s03if7r6yklyydn36hqjljg4f0p-binutils-wrapper-2.46.1/bin/ranlib -DCMAKE_AR=/nix/store/9cdv6s03if7r6yklyydn36hqjljg4f0p-binutils-wrapper-2.46.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25 -DBASALT_INSTANTIATIONS_DOUBLE:BOOL=FALSE -DBUILD_TESTS:BOOL=FALSE -DEIGEN_ROOT:STRING=/nix/store/ljy0z9367xlzd73c2rp4cnmkpqh6sf1z-eigen-3.4.1/include/eigen3 -DKDE_INSTALL_EXECROOTDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25 -DKDE_INSTALL_BINDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/bin -DKDE_INSTALL_SBINDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/sbin -DKDE_INSTALL_LIBDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share -DKDE_INSTALL_DATADIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/metainfo -DKDE_INSTALL_QTQCHDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/man -DKDE_INSTALL_INFODIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/etc -DKDE_INSTALL_CONFDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/share/systemd/user
-- The C compiler identification is GNU 16.2.0
-- The CXX compiler identification is GNU 16.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xpr2di452kmp3a60inpzr51drpfd9gxw-gcc-wrapper-16.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xpr2di452kmp3a60inpzr51drpfd9gxw-gcc-wrapper-16.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Mold linker not found. Using default linker.
-- Dind't find ccache
-- Detected Linux with gcc.
-- Found Eigen3: /nix/store/ljy0z9367xlzd73c2rp4cnmkpqh6sf1z-eigen-3.4.1/include/eigen3 (Required is exact version "3.4.0")
-- Found Eigen headers in: /nix/store/ljy0z9367xlzd73c2rp4cnmkpqh6sf1z-eigen-3.4.1/include/eigen3
-- Found TBB 2022.3 (interface version 12170) headers in: /nix/store/jiimnz097vkkxyr9qpwvv6px5rjac5sh-onetbb-2022.3.0-dev/include
-- Found OpenCV: / (found version "4.14.0") found components: core imgproc calib3d highgui
-- Found OpenCV 4.14.0 headers in: /nix/store/m566f66x2paw710vwdydb2szc7x6js2f-opencv-4.14.0/include/opencv4
-- Found OpenCV_LIBS: opencv_core;opencv_imgproc;opencv_calib3d;opencv_highgui
-- Found {fmt} 12.2.1 in: /nix/store/h6g5557ghirbbm8a42m4260izcwddh6i-fmt-12.2.1-dev/lib/cmake/fmt
-- Including internal Eigen from submodule
CMake Warning (deprecated) at thirdparty/basalt-headers/thirdparty/eigen/CMakeLists.txt:2 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.

-- Performing Test EIGEN_COMPILER_SUPPORT_CPP11
-- Performing Test EIGEN_COMPILER_SUPPORT_CPP11 - Success
-- Performing Test COMPILER_SUPPORT_std=cpp03
-- Performing Test COMPILER_SUPPORT_std=cpp03 - Success
-- Performing Test standard_math_library_linked_to_automatically
-- Performing Test standard_math_library_linked_to_automatically - Success
-- Standard libraries to link to explicitly: none
-- Performing Test COMPILER_SUPPORT_WERROR
-- Performing Test COMPILER_SUPPORT_WERROR - Success
-- Performing Test COMPILER_SUPPORT_pedantic
-- Performing Test COMPILER_SUPPORT_pedantic - Success
-- Performing Test COMPILER_SUPPORT_Wall
-- Performing Test COMPILER_SUPPORT_Wall - Success
-- Performing Test COMPILER_SUPPORT_Wextra
-- Performing Test COMPILER_SUPPORT_Wextra - Success
-- Performing Test COMPILER_SUPPORT_Wundef
-- Performing Test COMPILER_SUPPORT_Wundef - Success
-- Performing Test COMPILER_SUPPORT_Wcastalign
-- Performing Test COMPILER_SUPPORT_Wcastalign - Success
-- Performing Test COMPILER_SUPPORT_Wcharsubscripts
-- Performing Test COMPILER_SUPPORT_Wcharsubscripts - Success
-- Performing Test COMPILER_SUPPORT_Wnonvirtualdtor
-- Performing Test COMPILER_SUPPORT_Wnonvirtualdtor - Success
-- Performing Test COMPILER_SUPPORT_Wunusedlocaltypedefs
-- Performing Test COMPILER_SUPPORT_Wunusedlocaltypedefs - Success
-- Performing Test COMPILER_SUPPORT_Wpointerarith
-- Performing Test COMPILER_SUPPORT_Wpointerarith - Success
-- Performing Test COMPILER_SUPPORT_Wwritestrings
-- Performing Test COMPILER_SUPPORT_Wwritestrings - Success
-- Performing Test COMPILER_SUPPORT_Wformatsecurity
-- Performing Test COMPILER_SUPPORT_Wformatsecurity - Success
-- Performing Test COMPILER_SUPPORT_Wshorten64to32
-- Performing Test COMPILER_SUPPORT_Wshorten64to32 - Failed
-- Performing Test COMPILER_SUPPORT_Wlogicalop
-- Performing Test COMPILER_SUPPORT_Wlogicalop - Success
-- Performing Test COMPILER_SUPPORT_Wenumconversion
-- Performing Test COMPILER_SUPPORT_Wenumconversion - Success
-- Performing Test COMPILER_SUPPORT_Wcpp11extensions
-- Performing Test COMPILER_SUPPORT_Wcpp11extensions - Success
-- Performing Test COMPILER_SUPPORT_Wdoublepromotion
-- Performing Test COMPILER_SUPPORT_Wdoublepromotion - Success
-- Performing Test COMPILER_SUPPORT_Wshadow
-- Performing Test COMPILER_SUPPORT_Wshadow - Success
-- Performing Test COMPILER_SUPPORT_Wnopsabi
-- Performing Test COMPILER_SUPPORT_Wnopsabi - Success
-- Performing Test COMPILER_SUPPORT_Wnovariadicmacros
-- Performing Test COMPILER_SUPPORT_Wnovariadicmacros - Success
-- Performing Test COMPILER_SUPPORT_Wnolonglong
-- Performing Test COMPILER_SUPPORT_Wnolonglong - Success
-- Performing Test COMPILER_SUPPORT_fnochecknew
-- Performing Test COMPILER_SUPPORT_fnochecknew - Success
-- Performing Test COMPILER_SUPPORT_fnocommon
-- Performing Test COMPILER_SUPPORT_fnocommon - Success
-- Performing Test COMPILER_SUPPORT_fstrictaliasing
-- Performing Test COMPILER_SUPPORT_fstrictaliasing - Success
-- Performing Test COMPILER_SUPPORT_wd981
-- Performing Test COMPILER_SUPPORT_wd981 - Failed
-- Performing Test COMPILER_SUPPORT_wd2304
-- Performing Test COMPILER_SUPPORT_wd2304 - Failed
-- Performing Test COMPILER_SUPPORT_STRICTANSI
-- Performing Test COMPILER_SUPPORT_STRICTANSI - Failed
-- Performing Test COMPILER_SUPPORT_Qunusedarguments
-- Performing Test COMPILER_SUPPORT_Qunusedarguments - Failed
-- Performing Test COMPILER_SUPPORT_ansi
-- Performing Test COMPILER_SUPPORT_ansi - Success
-- Performing Test COMPILER_SUPPORT_OPENMP
-- Performing Test COMPILER_SUPPORT_OPENMP - Success
-- Looking for a Fortran compiler
-- Looking for a Fortran compiler - NOTFOUND
-- Found unsuitable Qt version "" from NOTFOUND
-- Qt4 not found, so disabling the mandelbrot and opengl demos
-- Could NOT find CHOLMOD (missing: CHOLMOD_INCLUDES CHOLMOD_LIBRARIES) 
-- Could NOT find UMFPACK (missing: UMFPACK_INCLUDES UMFPACK_LIBRARIES) 
-- Could NOT find KLU (missing: KLU_INCLUDES KLU_LIBRARIES) 
-- Could NOT find SuperLU (missing: SUPERLU_INCLUDES SUPERLU_LIBRARIES SUPERLU_VERSION_OK) (Required is at least version "4.0")
-- Checking for one of the modules 'hwloc'
-- A version of Pastix has been found but pastix_nompi.h does not exist in the include directory. Because Eigen tests require a version without MPI, we disable the Pastix backend.
-- 
-- Configured Eigen 3.4.0
-- 
-- Available targets (use: make TARGET):
-- ---------+--------------------------------------------------------------
-- Target   |   Description
-- ---------+--------------------------------------------------------------
-- install  | Install Eigen. Headers will be installed to:
--          |     <CMAKE_INSTALL_PREFIX>/<INCLUDE_INSTALL_DIR>
--          |   Using the following values:
--          |     CMAKE_INSTALL_PREFIX: /nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25
--          |     INCLUDE_INSTALL_DIR:  include/eigen3
--          |   Change the install location of Eigen headers using:
--          |     cmake . -DCMAKE_INSTALL_PREFIX=yourprefix
--          |   Or:
--          |     cmake . -DINCLUDE_INSTALL_DIR=yourdir
-- doc      | Generate the API documentation, requires Doxygen & LaTeX
-- blas     | Build BLAS library (not the same thing as Eigen)
-- uninstall| Remove files installed by the install target
-- ---------+--------------------------------------------------------------
-- 
-- Using Eigen3 from: /build/source/thirdparty/basalt-headers/thirdparty/eigen (include: $<BUILD_INTERFACE:/build/source/thirdparty/basalt-headers/thirdparty/eigen>;$<INSTALL_INTERFACE:include/eigen3>)
-- Including internal Sophus from submodule
CMake Warning (deprecated) at thirdparty/basalt-headers/thirdparty/Sophus/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.

-- Turning basic logging OFF
-- Using Sophus from: /build/source/thirdparty/basalt-headers/thirdparty/Sophus (include: $<BUILD_INTERFACE:/build/source/thirdparty/basalt-headers/thirdparty/Sophus>;$<INSTALL_INTERFACE:/nix/store/6xmmccndjqzsf4mzf34hyzx4p764f0ww-basalt-monado-0-unstable-2025-09-25/include>)
-- Including internal Cereal from submodule
CMake Warning (policy) at thirdparty/basalt-headers/thirdparty/cereal/CMakeLists.txt:111 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-author or -Wno-policy to
suppress it.

-- Found Boost: /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/lib/cmake/Boost-1.91.0/BoostConfig.cmake (found version "1.91.0") found components: serialization
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) 
-- Using cereal from: /build/source/thirdparty/basalt-headers/thirdparty/cereal (include: $<BUILD_INTERFACE:/build/source/thirdparty/basalt-headers/thirdparty/cereal/include>;$<INSTALL_INTERFACE:include>)
CMake Warning (deprecated) at thirdparty/ros/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.

CMake Warning (policy) at thirdparty/ros/CMakeLists.txt:17 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.
This warning is for project developers.  Use -Wno-author or -Wno-policy to
suppress it.

-- Found Boost: /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/lib/cmake/Boost-1.91.0/BoostConfig.cmake (found version "1.91.0") found components: date_time filesystem program_options regex
-- Found BZip2: /nix/store/47wryr7306wkn94rmhhnfa158h9bjh12-bzip2-1.0.8/lib/libbz2.so (found version "1.0.8")
-- Looking for BZ2_bzCompressInit
-- Looking for BZ2_bzCompressInit - found
CMake Warning (deprecated) at thirdparty/opengv/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.
This warning is for project developers.  Use -Wno-author or -Wno-deprecated
to suppress it.

-- liblz4 Found and Enabled
-- Found Eigen: '/nix/store/ljy0z9367xlzd73c2rp4cnmkpqh6sf1z-eigen-3.4.1/include/eigen3'
-- Found OpenGL: /nix/store/1bq72ylz0aky0aynrk9mwj1j60hr00fp-libglvnd-1.7.0/lib/libOpenGL.so  found components: OpenGL EGL
Package xcb was not found in the pkg-config search path.
Perhaps you should add the directory containing `xcb.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xcb', required by 'x11', not found
-- Found epoxy: /nix/store/lc7nmzr76b21cyhvk914gd6j6z4q7gn0-libepoxy-1.5.10/lib/libepoxy.so (found version "1.5.10")
-- V4L Found and Enabled
-- Found PkgConfig: /nix/store/9q4yhs04ai1nvsndx8mhx3w0izg3v05p-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Configuring done (11.6s)
-- Generating done (0.4s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    KDE_INSTALL_APPDIR
    KDE_INSTALL_AUTOSTARTDIR
    KDE_INSTALL_BINDIR
    KDE_INSTALL_CMAKEPACKAGEDIR
    KDE_INSTALL_CONFDIR
    KDE_INSTALL_DATADIR
    KDE_INSTALL_DATAROOTDIR
    KDE_INSTALL_DBUSDIR
    KDE_INSTALL_DBUSINTERFACEDIR
    KDE_INSTALL_DBUSSERVICEDIR
    KDE_INSTALL_DBUSSYSTEMSERVICEDIR
    KDE_INSTALL_DESKTOPDIR
    KDE_INSTALL_DOCBUNDLEDIR
    KDE_INSTALL_EXECROOTDIR
    KDE_INSTALL_ICONDIR
    KDE_INSTALL_INCLUDEDIR
    KDE_INSTALL_INFODIR
    KDE_INSTALL_KAPPTEMPLATESDIR
    KDE_INSTALL_KCFGDIR
    KDE_INSTALL_KCONFUPDATEDIR
    KDE_INSTALL_KFILETEMPLATESDIR
    KDE_INSTALL_KNOTIFYRCDIR
    KDE_INSTALL_KXMLGUIDIR
    KDE_INSTALL_LIBDIR
    KDE_INSTALL_LIBEXECDIR
    KDE_INSTALL_LOCALEDIR
    KDE_INSTALL_LOCALSTATEDIR
    KDE_INSTALL_LOGGINGCATEGORIESDIR
    KDE_INSTALL_MANDIR
    KDE_INSTALL_METAINFODIR
    KDE_INSTALL_MIMEDIR
    KDE_INSTALL_QCHDIR
    KDE_INSTALL_QTQCHDIR
    KDE_INSTALL_SBINDIR
    KDE_INSTALL_SHAREDSTATEDIR
    KDE_INSTALL_SOUNDDIR
    KDE_INSTALL_SYSCONFDIR
    KDE_INSTALL_SYSTEMDUNITDIR
    KDE_INSTALL_SYSTEMDUSERUNITDIR
    KDE_INSTALL_TEMPLATEDIR
    KDE_INSTALL_WALLPAPERDIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel checking
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash
[  0%] Building CXX object thirdparty/Pangolin/CMakeFiles/tinyobj.dir/components/tinyobj/src/tinyobj.cpp.o
[  0%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/bag.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  0%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/bag_player.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  1%] Linking CXX static library libtinyobj.a
[  1%] Built target tinyobj
[  1%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/Edge.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  1%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/FloatImage.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  2%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/buffer.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  2%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/bz2_stream.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  2%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/GLine2D.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  4%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/GLineSegment2D.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  4%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/chunked_file.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  4%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/Gaussian.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  4%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/GrayModel.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
In file included from /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:17,
                 from /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/shared_ptr.hpp:17,
                 from /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/chunked_file.h:42,
                 from /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/src/chunked_file.cpp:35:
In destructor 'boost::detail::shared_count::~shared_count()',
    inlined from 'boost::shared_ptr<rosbag::Stream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'rosbag::StreamFactory::~StreamFactory()' at /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/stream.h:103:19,
    inlined from 'void boost::detail::sp_ms_deleter<T>::destroy() [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:55:18,
    inlined from 'void boost::detail::sp_ms_deleter<T>::operator()(T*) [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:89:16,
    inlined from 'void boost::detail::sp_counted_impl_pd<P, D>::dispose() [with P = rosbag::StreamFactory*; D = boost::detail::sp_ms_deleter<rosbag::StreamFactory>]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_impl.hpp:113:12,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:118:20,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:114:10,
    inlined from 'boost::detail::shared_count::~shared_count()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:36,
    inlined from 'boost::shared_ptr<rosbag::UncompressedStream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:237:1:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:13: warning: array subscript 9 is outside array bounds of 'void [48]' [-Warray-bounds=]
  352 |         if( pi_ != 0 ) pi_->release();
      |             ^~~
In constructor 'boost::detail::shared_count::shared_count(P, boost::detail::sp_inplace_tag<D>) [with P = rosbag::UncompressedStream*; D = boost::detail::sp_ms_deleter<rosbag::UncompressedStream>]',
    inlined from 'boost::shared_ptr<T>::shared_ptr(Y*, D) [with Y = rosbag::UncompressedStream; D = boost::detail::sp_inplace_tag<boost::detail::sp_ms_deleter<rosbag::UncompressedStream> >; T = rosbag::UncompressedStream]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:292:67,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:224:28:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:180:19: note: at offset 72 into object of size 48 allocated by 'operator new'
  180 |             pi_ = new sp_counted_impl_pd< P, D >( p );
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In destructor 'boost::shared_ptr<rosbag::Stream>::~shared_ptr()',
    inlined from 'rosbag::StreamFactory::~StreamFactory()' at /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/stream.h:103:19,
    inlined from 'void boost::detail::sp_ms_deleter<T>::destroy() [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:55:18,
    inlined from 'void boost::detail::sp_ms_deleter<T>::operator()(T*) [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:89:16,
    inlined from 'void boost::detail::sp_counted_impl_pd<P, D>::dispose() [with P = rosbag::StreamFactory*; D = boost::detail::sp_ms_deleter<rosbag::StreamFactory>]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_impl.hpp:113:12,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:118:20,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:114:10,
    inlined from 'boost::detail::shared_count::~shared_count()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:36,
    inlined from 'boost::shared_ptr<rosbag::UncompressedStream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:237:1:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25: warning: array subscript 4 is outside array bounds of 'void [48]' [-Warray-bounds=]
  253 | template<class T> class shared_ptr
      |                         ^~~~~~~~~~
In constructor 'boost::detail::shared_count::shared_count(P, boost::detail::sp_inplace_tag<D>) [with P = rosbag::UncompressedStream*; D = boost::detail::sp_ms_deleter<rosbag::UncompressedStream>]',
    inlined from 'boost::shared_ptr<T>::shared_ptr(Y*, D) [with Y = rosbag::UncompressedStream; D = boost::detail::sp_inplace_tag<boost::detail::sp_ms_deleter<rosbag::UncompressedStream> >; T = rosbag::UncompressedStream]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:292:67,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:224:28:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:180:19: note: at offset 64 into object of size 48 allocated by 'operator new'
  180 |             pi_ = new sp_counted_impl_pd< P, D >( p );
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In destructor 'boost::detail::shared_count::~shared_count()',
    inlined from 'boost::shared_ptr<rosbag::Stream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'rosbag::StreamFactory::~StreamFactory()' at /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/stream.h:103:19,
    inlined from 'void boost::detail::sp_ms_deleter<T>::destroy() [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:55:18,
    inlined from 'void boost::detail::sp_ms_deleter<T>::operator()(T*) [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:89:16,
    inlined from 'void boost::detail::sp_counted_impl_pd<P, D>::dispose() [with P = rosbag::StreamFactory*; D = boost::detail::sp_ms_deleter<rosbag::StreamFactory>]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_impl.hpp:113:12,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:118:20,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:114:10,
    inlined from 'boost::detail::shared_count::~shared_count()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:36,
    inlined from 'boost::shared_ptr<rosbag::UncompressedStream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:237:1:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:13: warning: array subscript 7 is outside array bounds of 'void [48]' [-Warray-bounds=]
  352 |         if( pi_ != 0 ) pi_->release();
      |             ^~~
In constructor 'boost::detail::shared_count::shared_count(P, boost::detail::sp_inplace_tag<D>) [with P = rosbag::UncompressedStream*; D = boost::detail::sp_ms_deleter<rosbag::UncompressedStream>]',
    inlined from 'boost::shared_ptr<T>::shared_ptr(Y*, D) [with Y = rosbag::UncompressedStream; D = boost::detail::sp_inplace_tag<boost::detail::sp_ms_deleter<rosbag::UncompressedStream> >; T = rosbag::UncompressedStream]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:292:67,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:224:28:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:180:19: note: at offset 56 into object of size 48 allocated by 'operator new'
  180 |             pi_ = new sp_counted_impl_pd< P, D >( p );
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In destructor 'boost::shared_ptr<rosbag::Stream>::~shared_ptr()',
    inlined from 'rosbag::StreamFactory::~StreamFactory()' at /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/stream.h:103:19,
    inlined from 'void boost::detail::sp_ms_deleter<T>::destroy() [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:55:18,
    inlined from 'void boost::detail::sp_ms_deleter<T>::operator()(T*) [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:89:16,
    inlined from 'void boost::detail::sp_counted_impl_pd<P, D>::dispose() [with P = rosbag::StreamFactory*; D = boost::detail::sp_ms_deleter<rosbag::StreamFactory>]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_impl.hpp:113:12,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:118:20,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:114:10,
    inlined from 'boost::detail::shared_count::~shared_count()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:36,
    inlined from 'boost::shared_ptr<rosbag::UncompressedStream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:237:1:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25: warning: array subscript 3 is outside array bounds of 'void [48]' [-Warray-bounds=]
  253 | template<class T> class shared_ptr
      |                         ^~~~~~~~~~
In constructor 'boost::detail::shared_count::shared_count(P, boost::detail::sp_inplace_tag<D>) [with P = rosbag::UncompressedStream*; D = boost::detail::sp_ms_deleter<rosbag::UncompressedStream>]',
    inlined from 'boost::shared_ptr<T>::shared_ptr(Y*, D) [with Y = rosbag::UncompressedStream; D = boost::detail::sp_inplace_tag<boost::detail::sp_ms_deleter<rosbag::UncompressedStream> >; T = rosbag::UncompressedStream]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:292:67,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:224:28:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:180:19: note: at offset 48 into object of size 48 allocated by 'operator new'
  180 |             pi_ = new sp_counted_impl_pd< P, D >( p );
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/chunked_file.h:46:
In destructor 'rosbag::StreamFactory::~StreamFactory()',
    inlined from 'void boost::detail::sp_ms_deleter<T>::destroy() [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:55:18,
    inlined from 'void boost::detail::sp_ms_deleter<T>::operator()(T*) [with T = rosbag::StreamFactory]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:89:16,
    inlined from 'void boost::detail::sp_counted_impl_pd<P, D>::dispose() [with P = rosbag::StreamFactory*; D = boost::detail::sp_ms_deleter<rosbag::StreamFactory>]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_impl.hpp:113:12,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:118:20,
    inlined from 'void boost::detail::sp_counted_base::release()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/sp_counted_base_std_atomic.hpp:114:10,
    inlined from 'boost::detail::shared_count::~shared_count()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:352:36,
    inlined from 'boost::shared_ptr<rosbag::UncompressedStream>::~shared_ptr()' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:253:25,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:237:1:
/build/source/thirdparty/ros/ros_comm/tools/rosbag_storage/include/rosbag/stream.h:103:19: warning: array subscript 'rosbag::StreamFactory[0]' is partly outside array bounds of 'unsigned char [48]' [-Warray-bounds=]
  103 | class ROSBAG_DECL StreamFactory
      |                   ^~~~~~~~~~~~~
In constructor 'boost::detail::shared_count::shared_count(P, boost::detail::sp_inplace_tag<D>) [with P = rosbag::UncompressedStream*; D = boost::detail::sp_ms_deleter<rosbag::UncompressedStream>]',
    inlined from 'boost::shared_ptr<T>::shared_ptr(Y*, D) [with Y = rosbag::UncompressedStream; D = boost::detail::sp_inplace_tag<boost::detail::sp_ms_deleter<rosbag::UncompressedStream> >; T = rosbag::UncompressedStream]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/shared_ptr.hpp:292:67,
    inlined from 'typename boost::detail::sp_if_not_array<T>::type boost::make_shared(Args&& ...) [with T = rosbag::UncompressedStream; Args = {rosbag::ChunkedFile*}]' at /nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/make_shared_object.hpp:224:28:
/nix/store/c5kr5b8kv8h6sf4wbrkwjqsn21095mb2-boost-1.91.0-dev/include/boost/smart_ptr/detail/shared_count.hpp:180:19: note: at offset 32 into object of size 48 allocated by 'operator new'
  180 |             pi_ = new sp_counted_impl_pd< P, D >( p );
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[  4%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/Homography33.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  4%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/lz4_stream.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  5%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/message_instance.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  5%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/query.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  6%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/MathUtil.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  6%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/Quad.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  6%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/stream.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  6%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/uncompressed_stream.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  6%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/Segment.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  6%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/TagDetection.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  8%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/tools/rosbag_storage/src/view.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  8%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/roscpp_core/rostime/src/duration.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  9%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/TagDetector.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  9%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/roscpp_core/rostime/src/rate.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  9%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/roscpp_core/rostime/src/time.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[  9%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/TagFamily.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 10%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/roscpp_core/cpp_common/src/debug.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 10%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/roscpp_core/cpp_common/src/header.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 10%] Building CXX object thirdparty/ros/CMakeFiles/rosbag.dir/roscpp_core/roscpp_serialization/src/serialization.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 10%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/ethz_apriltag2/src/UnionFindSimple.cc.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 12%] Building C object thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/utilities/roslz4/src/lz4s.c.o
/build/source/thirdparty/ros/ros_comm/utilities/roslz4/src/lz4s.c: In function 'bufferToOutput':
/build/source/thirdparty/ros/ros_comm/utilities/roslz4/src/lz4s.c:184:24: error: implicit declaration of function 'LZ4_compress_limitedOutput' [-Wimplicit-function-declaration]
  184 |   uint32_t comp_size = LZ4_compress_limitedOutput(state->buffer,
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [thirdparty/ros/CMakeFiles/rosbag.dir/build.make:317: thirdparty/ros/CMakeFiles/rosbag.dir/ros_comm/utilities/roslz4/src/lz4s.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1701: thirdparty/ros/CMakeFiles/rosbag.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 13%] Building CXX object thirdparty/apriltag/CMakeFiles/apriltag.dir/src/apriltag.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 13%] Linking CXX static library libapriltag.a
[ 13%] Built target apriltag
make: *** [Makefile:156: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-cachyos, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/yjyzlba60d73wrg63794s7d9x4pxhm1k-source`

### Notify maintainers

@loco-choco

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607493
