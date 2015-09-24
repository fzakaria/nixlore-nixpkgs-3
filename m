From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cuneiform not building on unstable
Date: Thu, 24 Sep 2015 17:29:12 +0000
Message-ID: <10041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10041
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there

I notice that cuneiform isn't building anymore on unstable or rather a dependency... not really sure:

cuneiform-linux-1.1.0/cuneiform_src/Addfiles/API_PUMA/api_puma/SAMPLE/VB60/Example.frm
cuneiform-linux-1.1.0/cuneiform_src/Addfiles/API_PUMA/api_puma/SAMPLE/VB60/Example.vbp
cuneiform-linux-1.1.0/cuneiform_src/Addfiles/API_PUMA/api_puma/SAMPLE/VB60/Example.vbw
cuneiform-linux-1.1.0/cuneiform_src/Addfiles/API_PUMA/api_puma/doc/doxygen.css
cuneiform-linux-1.1.0/cuneiform_src/Addfiles/API_PUMA/api_puma/doc/PumaAPI.html
cuneiform-linux-1.1.0/cuneiform_src/Addfiles/API_PUMA/api_puma/doc/PumaAPI.rtf
-- Looking for IceConnectionNumber in ICE - found
-- Found X11: /nix/store/5x5i992clnjkn0dw5xsc43zigapxq7vy-libX11-1.6.3/lib/libX11.so
-- Looking for include file pthread.h
-- Looking for include file pthread.h - found
-- Looking for pthread_create
no
checking dynamic linker characteristics... -- The C compiler identification is GNU 4.9.3
-- Looking for pthread_create - not found
-- Looking for pthread_create in pthreads
GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking for shl_load... -- The CXX compiler identification is GNU 4.9.3
no
checking for shl_load in -ldld... -- Check for working C compiler: /nix/store/sbwkrizp91pn0pk4a4rqpp26i0vc8ynb-gcc-wrapper-4.9.3/bin/gcc
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
no
checking for dlopen... -- Check for working C compiler: /nix/store/sbwkrizp91pn0pk4a4rqpp26i0vc8ynb-gcc-wrapper-4.9.3/bin/gcc -- works
-- Detecting C compiler ABI info
no
checking for dlopen in -ldl... -- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Detecting C compiler ABI info - done
yes
checking whether a program can dlopen itself... -- Found OpenSSL: /nix/store/jp48cfzfj3cx8s4dznsdc3b428k2dyqx-openssl-1.0.1p/lib/libssl.so;/nix/store/jp48cfzfj3cx8s4dznsdc3b428k2dyqx-openssl-1.0.1p/lib/libcrypto.so (found version "1.0.1p")
-- Looking for _POSIX_TIMERS
-- Detecting C compile features
yes
checking whether a statically linked program can dlopen itself... -- Looking for _POSIX_TIMERS - found
no
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking whether to enable maintainer-specific portions of Makefiles... no
checking for cups-config... /nix/store/g7zgpcqmi3ih9hnn5racv8c9dlla842j-cups-2.0.4/bin/cups-config
checking whether to whether to build CUPS driver... yes
checking whether NLS is requested... yes
checking for msgfmt... no
checking for gmsgfmt... :
checking for xgettext... no
checking for msgmerge... no
checking for ld used by GCC... -- Found Automoc4: /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/bin/automoc4
-- Found Perl: /nix/store/wj9x8kjb27yw2cnnz2qbmlfr31siad72-perl-5.20.2/bin/perl (found version "5.20.2")
/nix/store/sbwkrizp91pn0pk4a4rqpp26i0vc8ynb-gcc-wrapper-4.9.3/bin/ld
checking if the linker (/nix/store/sbwkrizp91pn0pk4a4rqpp26i0vc8ynb-gcc-wrapper-4.9.3/bin/ld) is GNU ld... yes
checking for shared library run path origin... done
checking for CFPreferencesCopyAppValue... -- Found Phonon: /nix/store/z8x1dh4049fb1v806bqrkr4wxrgqiw8q-phonon-4.8.1/include (Required is at least version "4.3.80")
no
checking for CFLocaleCopyCurrent... -- Performing Test _OFFT_IS_64BIT
no
checking for GNU gettext in libc... -- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/sbwkrizp91pn0pk4a4rqpp26i0vc8ynb-gcc-wrapper-4.9.3/bin/g++
yes
checking whether to use NLS... yes
checking where the gettext function comes from... libc
checking whether to build CUPS PPD files... (automatic)
checking whether to build CUPS PPD files... no
checking whether to build CUPS 1.2 enhancements... yes
checking whether to build translated CUPS PPD files... no
checking whether to build globalized CUPS PPD files... no
checking whether to build simplified CUPS PPD files... no
checking whether to place CUPS PPD files at top level... no
checking whether to generate PostScript level 3 PPD files... yes
checking whether to build a statically-linked cups-genppd and rastertogutenprint.  WARNING: Please read the README and NEWS (release notes) CAREFULLY before using --disable-static-genppd!... yes
checking for foomatic-configure... no
checking whether to build foomatic data files... no
checking for foomatic-ppdfile... no
checking whether to make use of foomatic 3 extra features... no
checking for ijs-config... no
checking whether to build Ghostscript driver... no
checking whether to enable loadable modules... (automatic)
checking whether to turn on debugging in build... no
checking whether to turn on profiling in build... no
checking whether to use readline... yes
checking for pkg-config... /nix/store/h2yiwnj7v9w317s49hnymki6gbgnhmrz-pkg-config-0.28/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for LIBUSB... -- Performing Test _OFFT_IS_64BIT - Success
no
checking for gimptool-2.0... /nix/store/sml7b50s27jk70akkc54wbqp314qz5xm-gimp-2.8.14/bin/gimptool-2.0
checking for GTK2... yes
checking for GIMP2... -- Performing Test HAVE_FPIE_SUPPORT
yes
checking whether to build GIMP 2.x Print plugin... yes
checking whether to name GIMP 2.x Print plugin gutenprint (requires GIMP 2.2; normally used with GIMP 2.4 or above)... yes
checking whether to build Gutenprint GTK+-2.0 user interface library... yes
checking whether to install sample images... yes
checking whether to build escputil... yes
checking whether to build test programs... yes
checking whether to build Gutenprint documentation... yes
checking whether to build testpattern generator... yes
checking whether to install GIMP plugin in home directory... no
checking for iconv... -- Check for working CXX compiler: /nix/store/sbwkrizp91pn0pk4a4rqpp26i0vc8ynb-gcc-wrapper-4.9.3/bin/g++ -- works
-- Detecting CXX compiler ABI info
yes
-- Performing Test HAVE_FPIE_SUPPORT - Success
-- Performing Test __KDE_HAVE_W_OVERLOADED_VIRTUAL
-- Detecting CXX compile features
no
checking for gawk... (cached) gawk
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking dependency style of gcc... (cached) none
checking for gcc... (cached) gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to accept ISO C89... (cached) none needed
checking dependency style of gcc... (cached) none
checking whether gcc and cc understand -c and -o together... -- Performing Test __KDE_HAVE_W_OVERLOADED_VIRTUAL - Success
-- Performing Test __KDE_HAVE_GCC_VISIBILITY
yes
-- Performing Test __KDE_HAVE_GCC_VISIBILITY - Success
checking whether ln -s works... yes
checking for flex... no
checking for lex... no
checking for bison... no
checking for byacc... no
checking for test... /nix/store/g9ylzs9v9qbmx4n0dq441v65n4vy4g89-coreutils-8.24/bin/test
checking for true... /nix/store/g9ylzs9v9qbmx4n0dq441v65n4vy4g89-coreutils-8.24/bin/true
checking for find... /nix/store/xwps0yp6sa98f62mw2jmz8aab3z5zklm-findutils-4.4.2/bin/find
checking for perl... no
checking for glib-mkenums... /nix/store/mwijcv9fmkriy9h3j0ygycwsjmvaygf8-glib-2.44.1/bin/glib-mkenums
checking for convert... no
checking for texi2html... no
checking for dvips... no
checking for db2pdf... no
checking for dvipdf... no
checking for dvipdfm... no
checking for db2ps... no
checking for db2html... no
checking for doxygen... no
checking for dialog... no
checking if gcc supports -Wall... yes
checking if gcc supports -Wcast-align... yes
checking if gcc supports -Wstrict-prototypes... yes
checking if gcc supports -Wmissing-prototypes... yes
checking if gcc supports -Wmissing-declarations... yes
checking if gcc supports -Wnested-externs... yes
checking if gcc supports -Wwrite-strings... yes
checking if gcc supports -Werror-implicit-function-declaration... -- Detecting CXX compile features - done
-- Looking for sys/types.h
yes
checking if gcc supports -Winline... yes
checking if gcc supports -Wformat=2... yes
checking if gcc supports -finline-limit=131072... yes
checking if gcc supports -O6... -- Looking for sys/types.h - found
-- Looking for stdint.h
yes
checking if gcc supports __attribute__ syntax... yes
checking for readline in -lreadline... -- Found KDE 4.12 include dir: /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/include
-- Found KDE 4.12 library dir: /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/lib
-- Found the KDE4 kconfig_compiler preprocessor: /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/bin/kconfig_compiler
-- Found automoc4: /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/bin/automoc4
-- Looking for stdint.h - found
-- Looking for stddef.h
no
checking for readline in -lreadline... -- Found svn lib: /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/lib/libsvn_client-1.so;/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/lib/libsvn_subr-1.so;/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/lib/libsvn_ra-1.so;/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/lib/libsvn_fs-1.so;/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/lib/libsvn_delta-1.so;/nix/store/275z7mv3y49vazrw5m30kch2nny1ac4j-apr-1.5.2/lib/libapr-1.so
-- Found Perl: /nix/store/wj9x8kjb27yw2cnnz2qbmlfr31siad72-perl-5.20.2/bin/perl (found suitable version "5.20.2", minimum required is "5.10")
CMake Warning (dev) at /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:179 (get_directory_property):
  Policy CMP0059 is not set: Do no treat DEFINITIONS as a built-in directory
  property.  Run "cmake --help-policy CMP0059" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.
Call Stack (most recent call first):
  /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:243 (_add_automoc4_target)
  /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/share/apps/cmake/modules/KDE4Macros.cmake:679 (_automoc4_kde4_pre_target_handling)
  svn/ksvnd/CMakeLists.txt:10 (kde4_add_plugin)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:179 (get_directory_property):
  Policy CMP0059 is not set: Do no treat DEFINITIONS as a built-in directory
  property.  Run "cmake --help-policy CMP0059" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.
Call Stack (most recent call first):
  /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:243 (_add_automoc4_target)
  /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/share/apps/cmake/modules/KDE4Macros.cmake:1003 (_automoc4_kde4_pre_target_handling)
  svn/svnhelper/CMakeLists.txt:12 (kde4_add_executable)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Looking for stddef.h - found
CMake Warning (dev) at /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:179 (get_directory_property):
  Policy CMP0059 is not set: Do no treat DEFINITIONS as a built-in directory
  property.  Run "cmake --help-policy CMP0059" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.
Call Stack (most recent call first):
  /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:243 (_add_automoc4_target)
  /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/share/apps/cmake/modules/KDE4Macros.cmake:679 (_automoc4_kde4_pre_target_handling)
  svn/CMakeLists.txt:22 (kde4_add_plugin)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Check size of void*
CMake Warning (dev) at /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:179 (get_directory_property):
  Policy CMP0059 is not set: Do no treat DEFINITIONS as a built-in directory
  property.  Run "cmake --help-policy CMP0059" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.
Call Stack (most recent call first):
  /nix/store/6qni8vsvbai11ab3gnbsl0fns40lmk4g-automoc4-0.9.88/lib/automoc4/Automoc4Config.cmake:243 (_add_automoc4_target)
  /nix/store/i90mrmniagmbzsggln7l0dzq733ph9fs-kdelibs-4.14.10/share/apps/cmake/modules/KDE4Macros.cmake:679 (_automoc4_kde4_pre_target_handling)
  perldoc/CMakeLists.txt:7 (kde4_add_plugin)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done
no
checking for readline in -lreadline... -- Generating done
-- Build files have been written to: /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/build
building
make flags: SHELL=/nix/store/bfd579lvzlgcqcsbbs4n4aji7sxm45nx-bash-4.3-p42/bin/bash
Scanning dependencies of target kio_svn_automoc
[  0%] Built target kio_svn_automoc
[  4%] Generating ksvndinterface.cpp, ksvndinterface.h
-- Check size of void\* - done
[  8%] Generating ksvndinterface.moc
no
checking for readline in -lreadline... -- Performing Test HAVE_GCCVISIBILITY
Scanning dependencies of target kio_svn
[ 13%] Building CXX object svn/CMakeFiles/kio_svn.dir/kio_svn_automoc.o
-- Performing Test HAVE_GCCVISIBILITY - Success
-- Looking for include file endian.h
[ 17%] Building CXX object svn/CMakeFiles/kio_svn.dir/svn.o
no
checking for dlopen in -ldl... (cached) yes
checking for pow in -lm... -- Looking for include file endian.h - found
-- Found ImageMagick: /nix/store/l2i5i6yjbcqdx6zyjrlsvzw1njzd2jl3-imagemagick-6.9.2-0/lib/libMagick++-6.Q16.so (found version "6.9.2-0")
-- ImageMagick++ found at /nix/store/l2i5i6yjbcqdx6zyjrlsvzw1njzd2jl3-imagemagick-6.9.2-0/include/ImageMagick.
-- Adding __snp.c to individual libraries.
yes
checking for pow in -lm... (cached) yes
checking for gzgets in -lz... -- Configuring done
yes
checking for cups-config... (cached) /nix/store/g7zgpcqmi3ih9hnn5racv8c9dlla842j-cups-2.0.4/bin/cups-config
checking for ANSI C header files... (cached) yes
checking getopt.h usability... yes
checking getopt.h presence... yes
checking for getopt.h... yes
checking readline/readline.h usability... WARNING: Target "rstr" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rpstr" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "cline" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
no
checking readline/readline.h presence... WARNING: Target "fon32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "leo32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
no
checking for readline/readline.h... no
checking for dlfcn.h... (cached) yes
checking fcntl.h usability... WARNING: Target "evn32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "cpage" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "cimage" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking fcntl.h presence... WARNING: Target "cfio" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking for fcntl.h... yes
checking limits.h usability... WARNING: Target "cuneiform" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking limits.h presence... yes
checking for limits.h... yes
checking locale.h usability... WARNING: Target "rline" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rcutp" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking locale.h presence... WARNING: Target "msk32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking for locale.h... yes
checking ltdl.h usability... WARNING: Target "rling" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rlings" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
no
checking ltdl.h presence... WARNING: Target "ctb32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
no
checking for ltdl.h... no
checking stdarg.h usability... WARNING: Target "std32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "pass2" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rbal" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "r3532" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking stdarg.h presence... WARNING: Target "loc32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking for stdarg.h... yes
WARNING: Target "ced" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
WARNING: Target "exc" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
checking sys/time.h usability... WARNING: Target "rimage" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rverline" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rout" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking sys/time.h presence... /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In function 'svn_error_t\* open_tmp_file(apr_file_t**, void_, apr_pool_t_)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:95:14: warning: 'char\* svn_path_join(const char_, const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:114) [-Wdeprecated-declarations]
   truepath = svn_path_join (truepath, "tempfile", pool);
              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:95:55: warning: 'char_ svn_path_join(const char_, const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:114) [-Wdeprecated-declarations]
   truepath = svn_path_join (truepath, "tempfile", pool);
                                                       ^
In file included from /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_types.h:1353:0,
                 from /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:55,
                 from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:42:
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:98:12: warning: 'svn_error_t_ svn_io_open_unique_file(apr_file_t**, const char**, const char_, const char_, svn_boolean_t, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_io.h:302) [-Wdeprecated-declarations]
   SVN_ERR (svn_io_open_unique_file (fp, &ignored_filename,
            ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:99:65: warning: 'svn_error_t_ svn_io_open_unique_file(apr_file_t**, const char**, const char_, const char_, svn_boolean_t, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_io.h:302) [-Wdeprecated-declarations]
                                     truepath, ".tmp", true, pool));
                                                                 ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In function 'int compare_items_as_paths(const svn_sort__item_t_, const svn_sort__item_t_)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:112:49: error: invalid use of incomplete type 'const svn_sort__item_t {aka const struct svn_sort__item_t}'
   return svn_path_compare_paths ((const char *)a->key, (const char *)b->key);
                                                 ^
In file included from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:41:0:
/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_sorts.h:55:16: error: forward declaration of 'const svn_sort__item_t {aka const struct svn_sort__item_t}'
 typedef struct svn_sort__item_t svn_sort__item_t;
                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:112:71: error: invalid use of incomplete type 'const svn_sort__item_t {aka const struct svn_sort__item_t}'
   return svn_path_compare_paths ((const char *)a->key, (const char *)b->key);
                                                                       ^
In file included from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:41:0:
/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_sorts.h:55:16: error: forward declaration of 'const svn_sort__item_t {aka const struct svn_sort__item_t}'
 typedef struct svn_sort__item_t svn_sort__item_t;
                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In constructor 'kio_svnProtocol::kio_svnProtocol(const QByteArray&, const QByteArray&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:123:22: warning: 'svn_error_t_ svn_client_create_context(svn_client_ctx_t**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1079) [-Wdeprecated-declarations]
   svn_error_t *err = svn_client_create_context(&ctx, pool);
                      ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:123:58: warning: 'svn_error_t_ svn_client_create_context(svn_client_ctx_t**, apr_pool_t*)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1079) [-Wdeprecated-declarations]
   svn_error_t *err = svn_client_create_context(&ctx, pool);
                                                          ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:148:3: warning: 'void svn_client_get_simple_provider(svn_auth_provider_object_t**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:151) [-Wdeprecated-declarations]
   svn_client_get_simple_provider(&provider,pool);
   ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:148:48: warning: 'void svn_client_get_simple_provider(svn_auth_provider_object_t__, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:151) [-Wdeprecated-declarations]
   svn_client_get_simple_provider(&provider,pool);
                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:150:3: warning: 'void svn_client_get_username_provider(svn_auth_provider_object_t**, apr_pool_t*)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:198) [-Wdeprecated-declarations]
   svn_client_get_username_provider(&provider,pool);
   ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:150:50: warning: 'void svn_client_get_username_provider(svn_auth_provider_object_t**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:198) [-Wdeprecated-declarations]
   svn_client_get_username_provider(&provider,pool);
                                                  ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:154:3: warning: 'void svn_client_get_simple_prompt_provider(svn_auth_provider_object_t__, svn_auth_simple_prompt_func_t, void_, int, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:103) [-Wdeprecated-declarations]
   svn_client_get_simple_prompt_provider (&provider,kio_svnProtocol::checkAuth,this,2,pool);
   ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:154:90: warning: 'void svn_client_get_simple_prompt_provider(svn_auth_provider_object_t__, svn_auth_simple_prompt_func_t, void_, int, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:103) [-Wdeprecated-declarations]
   svn_client_get_simple_prompt_provider (&provider,kio_svnProtocol::checkAuth,this,2,pool);
                                                                                          ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:162:3: warning: 'void svn_client_get_ssl_server_trust_file_provider(svn_auth_provider_object_t__, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:214) [-Wdeprecated-declarations]
   svn_client_get_ssl_server_trust_file_provider (&provider, pool);
   ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:162:65: warning: 'void svn_client_get_ssl_server_trust_file_provider(svn_auth_provider_object_t**, apr_pool_t*)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:214) [-Wdeprecated-declarations]
   svn_client_get_ssl_server_trust_file_provider (&provider, pool);
                                                                 ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:164:3: warning: 'void svn_client_get_ssl_client_cert_file_provider(svn_auth_provider_object_t**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:231) [-Wdeprecated-declarations]
   svn_client_get_ssl_client_cert_file_provider (&provider, pool);
   ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:164:64: warning: 'void svn_client_get_ssl_client_cert_file_provider(svn_auth_provider_object_t__, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:231) [-Wdeprecated-declarations]
   svn_client_get_ssl_client_cert_file_provider (&provider, pool);
                                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:271:56: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_cat (bt->string_stream, svn_path_canonicalize( target.toUtf8(),subpool ),&rev,ctx, subpool);
                                                        ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:271:103: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_cat (bt->string_stream, svn_path_canonicalize( target.toUtf8(),subpool ),&rev,ctx, subpool);
                                                                                                       ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:271:122: warning: 'svn_error_t_ svn_client_cat(svn_stream_t_, const char_, const svn_opt_revision_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:5925) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_cat (bt->string_stream, svn_path_canonicalize( target.toUtf8(),subpool ),&rev,ctx, subpool);
                                                                                                                          ^
checking for sys/types.h... (cached) yes
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::put(const KUrl&, int, KIO::JobFlags)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:327:2: warning: 'void svn_path_split(const char_, const char**, const char**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:243) [-Wdeprecated-declarations]
  svn_path_split (url.url().toUtf8(), &parent_URL, &basename, subpool);
  ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:327:69: warning: 'void svn_path_split(const char_, const char**, const char**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:243) [-Wdeprecated-declarations]
  svn_path_split (url.url().toUtf8(), &parent_URL, &basename, subpool);
                                                                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:329:8: warning: 'svn_error_t_ svn_ra_init_ra_libs(void**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_ra.h:2543) [-Wdeprecated-declarations]
  err = svn_ra_init_ra_libs (&ra_baton, pool);
        ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:329:44: warning: 'svn_error_t_ svn_ra_init_ra_libs(void**, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_ra.h:2543) [-Wdeprecated-declarations]
  err = svn_ra_init_ra_libs (&ra_baton, pool);
                                            ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:332:8: warning: 'svn_error_t_ svn_ra_get_ra_library(svn_ra_plugin_t**, void_, const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_ra.h:2556) [-Wdeprecated-declarations]
  err = svn_ra_get_ra_library (&ra_lib, ra_baton, parent_URL, subpool);
        ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:332:69: warning: 'svn_error_t_ svn_ra_get_ra_library(svn_ra_plugin_t**, void_, const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_ra.h:2556) [-Wdeprecated-declarations]
  err = svn_ra_get_ra_library (&ra_lib, ra_baton, parent_URL, subpool);
                                                                     ^
checking time.h usability... /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:387:13: warning: 'svn_stream_t_ svn_stream_from_aprfile(apr_file_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_io.h:1101) [-Wdeprecated-declarations]
  contents = svn_stream_from_aprfile (f, pool);
             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:387:45: warning: 'svn_stream_t\* svn_stream_from_aprfile(apr_file_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_io.h:1101) [-Wdeprecated-declarations]
  contents = svn_stream_from_aprfile (f, pool);
                                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::stat(const KUrl&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:476:8: warning: 'svn_error_t\* svn_ra_open(svn_ra_session_t**, const char_, const svn_ra_callbacks_t_, void_, apr_hash_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_ra.h:781) [-Wdeprecated-declarations]
  err = svn_ra_open(&session,svn_path_canonicalize( target.toUtf8(), subpool ),cbtable,callbackbt,ctx->config,subpool);
        ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:476:29: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  err = svn_ra_open(&session,svn_path_canonicalize( target.toUtf8(), subpool ),cbtable,callbackbt,ctx->config,subpool);
                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:476:77: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  err = svn_ra_open(&session,svn_path_canonicalize( target.toUtf8(), subpool ),cbtable,callbackbt,ctx->config,subpool);
                                                                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:476:117: warning: 'svn_error_t\* svn_ra_open(svn_ra_session_t**, const char_, const svn_ra_callbacks_t_, void_, apr_hash_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_ra.h:781) [-Wdeprecated-declarations]
  err = svn_ra_open(&session,svn_path_canonicalize( target.toUtf8(), subpool ),cbtable,callbackbt,ctx->config,subpool);
                                                                                                                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:505:36: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  kDebug(7128) << "Checked Path" << svn_path_canonicalize( target.toUtf8(), subpool );
                                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:505:84: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  kDebug(7128) << "Checked Path" << svn_path_canonicalize( target.toUtf8(), subpool );
                                                                                    ^
WARNING: Target "rblock" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::listDir(const KUrl&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:543:21: warning: 'svn_error_t\* svn_client_ls(apr_hash_t**, const char_, svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:5844) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_ls (&dirents, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, false, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:543:46: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_ls (&dirents, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, false, ctx, subpool);
                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:543:94: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_ls (&dirents, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, false, ctx, subpool);
                                                                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:543:122: warning: 'svn_error_t_ svn_client_ls(apr_hash_t**, const char_, svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:5844) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_ls (&dirents, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, false, ctx, subpool);
                                                                                                                          ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:553:67: error: 'svn_sort__hash' was not declared in this scope
   array = svn_sort__hash (dirents, compare_items_as_paths, subpool);
                                                                   ^
In file included from /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_sorts.h:33:0,
                 from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:41:
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:562:12: error: invalid use of incomplete type 'struct svn_sort__item_t'
    item = &APR_ARRAY_IDX (array, i, svn_sort__item_t);
            ^
In file included from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:41:0:
/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_sorts.h:55:16: error: forward declaration of 'struct svn_sort__item_t'
 typedef struct svn_sort__item_t svn_sort__item_t;
                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:564:38: error: invalid use of incomplete type 'svn_sort__item_t {aka struct svn_sort__item_t}'
    utf8_entryname = (const char_)item->key;
                                      ^
In file included from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:41:0:
/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_sorts.h:55:16: error: forward declaration of 'svn_sort__item_t {aka struct svn_sort__item_t}'
 typedef struct svn_sort__item_t svn_sort__item_t;
                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:566:71: error: invalid use of incomplete type 'svn_sort__item_t {aka struct svn_sort__item_t}'
    dirent = (svn_dirent_t_)apr_hash_get (dirents, utf8_entryname, item->klen);
                                                                       ^
In file included from /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:41:0:
/nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_sorts.h:55:16: error: forward declaration of 'svn_sort__item_t {aka struct svn_sort__item_t}'
 typedef struct svn_sort__item_t svn_sort__item_t;
                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::copy(const KUrl&, const KUrl&, int, KIO::JobFlags)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:642:21: warning: 'svn_error_t_ svn_client_copy(svn_client_commit_info_t**, const char_, const svn_opt_revision_t_, const char_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4677) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_copy(&commit_info, srcsvn.toUtf8(), &rev, destsvn.toUtf8(), ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:642:104: warning: 'svn_error_t_ svn_client_copy(svn_client_commit_info_t**, const char_, const svn_opt_revision_t_, const char_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4677) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_copy(&commit_info, srcsvn.toUtf8(), &rev, destsvn.toUtf8(), ctx, subpool);
                                                                                                        ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::mkdir(const KUrl::List&, int)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:664:47: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
   const char __target = apr_pstrdup( subpool, svn_path_canonicalize( apr_pstrdup( subpool, cur.toUtf8() ), subpool ) );
                                               ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:664:116: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
   const char __target = apr_pstrdup( subpool, svn_path_canonicalize( apr_pstrdup( subpool, cur.toUtf8() ), subpool ) );
                                                                                                                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:669:21: warning: 'svn_error_t_ svn_client_mkdir(svn_client_commit_info_t**, const apr_array_header_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1770) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_mkdir(&commit_info,targets,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:669:70: warning: 'svn_error_t_ svn_client_mkdir(svn_client_commit_info_t**, const apr_array_header_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1770) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_mkdir(&commit_info,targets,ctx,subpool);
                                                                      ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::mkdir(const KUrl&, int)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:691:21: warning: 'svn_error_t_ svn_client_mkdir(svn_client_commit_info_t**, const apr_array_header_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1770) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_mkdir(&commit_info,targets,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:691:70: warning: 'svn_error_t_ svn_client_mkdir(svn_client_commit_info_t**, const apr_array_header_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1770) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_mkdir(&commit_info,targets,ctx,subpool);
                                                                      ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'virtual void kio_svnProtocol::del(const KUrl&, bool)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:713:21: warning: 'svn_error_t_ svn_client_delete(svn_client_commit_info_t**, const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1879) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_delete(&commit_info,targets,false/_force remove locally modified files in wc_/,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:713:122: warning: 'svn_error_t_ svn_client_delete(svn_client_commit_info_t**, const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1879) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_delete(&commit_info,targets,false/_force remove locally modified files in wc_/,ctx,subpool);
                                                                                                                          ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:758:21: warning: 'svn_error_t_ svn_client_move(svn_client_commit_info_t**, const char_, const svn_opt_revision_t_, const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4899) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_move(&commit_info, srcsvn.toUtf8(), &rev, destsvn.toUtf8(), false/_force remove locally modified files in wc_/, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:758:156: warning: 'svn_error_t_ svn_client_move(svn_client_commit_info_t**, const char_, const svn_opt_revision_t_, const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4899) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_move(&commit_info, srcsvn.toUtf8(), &rev, destsvn.toUtf8(), false/_force remove locally modified files in wc_/, ctx, subpool);
                                                                                                                                                            ^
yes
checking time.h presence... WARNING: Target "rselstr" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::svn_diff(const KUrl&, const KUrl&, int, int, const QString&, const QString&, bool)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1014:22: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path1 = svn_path_canonicalize( apr_pstrdup( subpool, source.toUtf8() ), subpool );
                      ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1014:94: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path1 = svn_path_canonicalize( apr_pstrdup( subpool, source.toUtf8() ), subpool );
                                                                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1015:22: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path2 = svn_path_canonicalize( apr_pstrdup( subpool, target.toUtf8() ), subpool );
                      ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1015:94: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path2 = svn_path_canonicalize( apr_pstrdup( subpool, target.toUtf8() ), subpool );
                                                                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1018:11: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
   path1 = svn_path_canonicalize( apr_pstrdup( subpool, nurl1.path().toUtf8() ), subpool );
           ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1018:89: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
   path1 = svn_path_canonicalize( apr_pstrdup( subpool, nurl1.path().toUtf8() ), subpool );
                                                                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1021:11: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
   path2 = svn_path_canonicalize( apr_pstrdup( subpool, nurl2.path().toUtf8() ), subpool );
           ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1021:89: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
   path2 = svn_path_canonicalize( apr_pstrdup( subpool, nurl2.path().toUtf8() ), subpool );
                                                                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1035:21: warning: 'svn_error_t\* svn_client_diff(const apr_array_header_t_, const char_, const svn_opt_revision_t_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_boolean_t, svn_boolean_t, apr_file_t_, apr_file_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:3232) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_diff (options, path1, &revision1, path2, &revision2, recurse, false, true, outfile, NULL, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1035:134: warning: 'svn_error_t_ svn_client_diff(const apr_array_header_t_, const char_, const svn_opt_revision_t_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_boolean_t, svn_boolean_t, apr_file_t_, apr_file_t_, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:3232) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_diff (options, path1, &revision1, path2, &revision2, recurse, false, true, outfile, NULL, ctx, subpool);
                                                                                                                                      ^
yes
checking for time.h... yes
checking for unistd.h... (cached) yes
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::svn_switch(const KUrl&, const KUrl&, int, const QString&, bool)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1078:21: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path = svn_path_canonicalize( apr_pstrdup( subpool, source.toUtf8() ), subpool );
                     ^
checking for an ANSI C-conforming const... /tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1078:93: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path = svn_path_canonicalize( apr_pstrdup( subpool, source.toUtf8() ), subpool );
                                                                                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1079:20: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _url = svn_path_canonicalize( apr_pstrdup( subpool, target.toUtf8() ), subpool );
                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1079:92: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _url = svn_path_canonicalize( apr_pstrdup( subpool, target.toUtf8() ), subpool );
                                                                                            ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1084:21: warning: 'svn_error_t_ svn_client_switch(svn_revnum_t_, const char_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1540) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_switch (NULL/_result revision_/, path, url, &rev, recurse, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1084:103: warning: 'svn_error_t_ svn_client_switch(svn_revnum_t_, const char_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1540) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_switch (NULL/_result revision_/, path, url, &rev, recurse, ctx, subpool);
                                                                                                       ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::update(const KUrl&, int, const QString&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1108:21: warning: 'svn_error_t_ svn_client_update(svn_revnum_t_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1415) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_update (NULL, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, true, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1108:46: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_update (NULL, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1108:94: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_update (NULL, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1108:121: warning: 'svn_error_t_ svn_client_update(svn_revnum_t_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1415) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_update (NULL, svn_path_canonicalize( target.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                                                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::import(const KUrl&, const KUrl&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1133:21: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path = svn_path_canonicalize( apr_pstrdup( subpool, source.toUtf8() ), subpool );
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1133:93: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _path = svn_path_canonicalize( apr_pstrdup( subpool, source.toUtf8() ), subpool );
                                                                                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1134:20: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _url = svn_path_canonicalize( apr_pstrdup( subpool, target.toUtf8() ), subpool );
                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1134:92: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  const char _url = svn_path_canonicalize( apr_pstrdup( subpool, target.toUtf8() ), subpool );
                                                                                            ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1137:21: warning: 'svn_error_t_ svn_client_import(svn_client_commit_info_t**, const char_, const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2074) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_import(&commit_info,path,url,nonrecursive,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1137:85: warning: 'svn_error_t_ svn_client_import(svn_client_commit_info_t**, const char_, const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2074) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_import(&commit_info,path,url,nonrecursive,ctx,subpool);
                                                                                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::checkout(const KUrl&, const KUrl&, int, const QString&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1161:21: warning: 'svn_error_t_ svn_client_checkout(svn_revnum_t_, const char_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1267) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_checkout (NULL/_ rev actually checkedout _/, svn_path_canonicalize( target.toUtf8(), subpool ), svn_path_canonicalize ( dpath.toUtf8(), subpool ), &rev, true, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1161:77: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_checkout (NULL/_ rev actually checkedout _/, svn_path_canonicalize( target.toUtf8(), subpool ), svn_path_canonicalize ( dpath.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1161:125: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_checkout (NULL/_ rev actually checkedout _/, svn_path_canonicalize( target.toUtf8(), subpool ), svn_path_canonicalize ( dpath.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                                                                             ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1161:128: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_checkout (NULL/_ rev actually checkedout _/, svn_path_canonicalize( target.toUtf8(), subpool ), svn_path_canonicalize ( dpath.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                                                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1161:176: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_checkout (NULL/_ rev actually checkedout _/, svn_path_canonicalize( target.toUtf8(), subpool ), svn_path_canonicalize ( dpath.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                                                                                                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1161:203: warning: 'svn_error_t_ svn_client_checkout(svn_revnum_t_, const char_, const char_, const svn_opt_revision_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1267) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_checkout (NULL/_ rev actually checkedout _/, svn_path_canonicalize( target.toUtf8(), subpool ), svn_path_canonicalize ( dpath.toUtf8(), subpool ), &rev, true, ctx, subpool);
                                                                                                                                                                                                           ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::commit(const KUrl::List&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1182:75: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations](*%28%28 const char ** %29apr_array_push%28%28 apr_array_header_t* %29targets%29%29) = svn_path_canonicalize( nurl.path().toUtf8(), subpool );
                                                                           ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1182:128: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations](*%28%28 const char ** %29apr_array_push%28%28 apr_array_header_t* %29targets%29%29) = svn_path_canonicalize( nurl.path().toUtf8(), subpool );
                                                                                                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1186:21: warning: 'svn_error_t\* svn_client_commit(svn_client_commit_info_t**, const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2278) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_commit(&commit_info,targets,nonrecursive,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1186:84: warning: 'svn_error_t_ svn_client_commit(svn_c/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1229:36: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_add(svn_path_canonicalize( nurl.path().toUtf8(), subpool ),nonrecursive,ctx,subpool);
                                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1229:89: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_add(svn_path_canonicalize( nurl.path().toUtf8(), subpool ),nonrecursive,ctx,subpool);
                                                                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1229:115: warning: 'svn_error_t_ svn_client_add(const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1672) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_add(svn_path_canonicalize( nurl.path().toUtf8(), subpool ),nonrecursive,ctx,subpool);
                                                                                                                   ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::wc_delete(const KUrl::List&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1250:75: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations](*%28%28 const char ** %29apr_array_push%28%28 apr_array_header_t* %29targets%29%29) = svn_path_canonicalize( nurl.path().toUtf8(), subpool );
                                                                           ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1250:128: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations](*%28%28 const char ** %29apr_array_push%28%28 apr_array_header_t* %29targets%29%29) = svn_path_canonicalize( nurl.path().toUtf8(), subpool );
                                                                                                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1254:21: warning: 'svn_error_t\* svn_client_delete(svn_client_commit_info_t**, const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1879) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_delete(&commit_info,targets,nonrecursive,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1254:84: warning: 'svn_error_t_ svn_client_delete(svn_client_commit_info_t**, const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:1879) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_delete(&commit_info,targets,nonrecursive,ctx,subpool);
                                                                                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::wc_revert(const KUrl::List&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1275:75: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations](*%28%28 const char ** %29apr_array_push%28%28 apr_array_header_t* %29targets%29%29) = svn_path_canonicalize( nurl.path().toUtf8(), subpool );
                                                                           ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1275:128: warning: 'const char\* svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations](*%28%28 const char ** %29apr_array_push%28%28 apr_array_header_t* %29targets%29%29) = svn_path_canonicalize( nurl.path().toUtf8(), subpool );
                                                                                                                                ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1279:21: warning: 'svn_error_t\* svn_client_revert(const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4350) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_revert(targets,nonrecursive,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1279:71: warning: 'svn_error_t_ svn_client_revert(const apr_array_header_t_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4350) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_revert(targets,nonrecursive,ctx,subpool);
                                                                       ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::wc_status(const KUrl&, bool, bool, bool, int, const QString&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:21: warning: 'svn_error_t_ svn_client_status(svn_revnum_t_, const char_, svn_opt_revision_t_, svn_wc_status_func_t, void_, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2679) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:52: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                                                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:105: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                                                                                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:201: warning: 'svn_error_t_ svn_client_status(svn_revnum_t_, const char_, svn_opt_revision_t_, svn_wc_status_func_t, void_, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2679) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                                                                                                                                                                                                         ^
yes
checking for inline... WARNING: Target "rfrmt" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item./tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In static member function 'static svn_error_t_ kio_svnProtocol::commitLogPrompt(const char**, const char*_, apr_array_header_t_, void_, apr_pool_t_)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1383:19: warning: unused variable 'p' [-Wunused-variable]
  kio_svnProtocol _p = ( kio_svnProtocol_ )baton;
                   ^

/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::wc_resolve(const KUrl&, bool)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:21: warning: 'svn_error_t\* svn_client_resolved(const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4374) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:41: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:94: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                                                                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:116: warning: 'svn_error_t_ svn_client_resolved(const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4374) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                                                                                                                    ^
WARNING: Target "rshelllines" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
inline
checking for off_t... WARNING: Target "lns32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rreccom" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "smetric" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rneg" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking for size_t... WARNING: Target "rpic" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
svn/CMakeFiles/kio_svn.dir/build.make:97: recipe for target 'svn/CMakeFiles/kio_svn.dir/svn.o' failed
make[2]: *_\* [svn/CMakeFiles/kio_svn.dir/svn.o] Error 1
CMakeFiles/Makefile2:126: recipe for target 'svn/CMakeFiles/kio_svn.dir/all' failed
make[1]: **\* [svn/CMakeFiles/kio_svn.dir/all] Error 2
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::wc_status(const KUrl&, bool, bool, bool, int, const QString&)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:21: warning: 'svn_error_t\* svn_client_status(svn_revnum_t_, const char_, svn_opt_revision_t_, svn_wc_status_func_t, void_, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2679) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:52: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                                                    ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:105: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                                                                                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1301:201: warning: 'svn_error_t_ svn_client_status(svn_revnum_t_, const char_, svn_opt_revision_t_, svn_wc_status_func_t, void_, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:2679) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_status(&result_rev, svn_path_canonicalize( nurl.path().toUtf8(), subpool ), &rev, kio_svnProtocol::status, this, fullRecurse, getAll, checkRepos, no_ignore, ctx, subpool);
                                                                                                                                                                                                         ^
yes
checking for inline... WARNING: Target "rfrmt" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item./tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In static member function 'static svn_error_t_ kio_svnProtocol::commitLogPrompt(const char**, const char**, apr_array_header_t_, void_, apr_pool_t_)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1383:19: warning: unused variable 'p' [-Wunused-variable]
  kio_svnProtocol *p = ( kio_svnProtocol_ )baton;
                   ^

/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp: In member function 'void kio_svnProtocol::wc_resolve(const KUrl&, bool)':
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:21: warning: 'svn_error_t\* svn_client_resolved(const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4374) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                     ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:41: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                                         ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:94: warning: 'const char_ svn_path_canonicalize(const char_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_path.h:284) [-Wdeprecated-declarations]
  svn_error_t _err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                                                                                              ^
/tmp/nix-build-kdesdk-kioslaves-4.14.3.drv-0/kdesdk-kioslaves-4.14.3/svn/svn.cpp:1667:116: warning: 'svn_error_t_ svn_client_resolved(const char_, svn_boolean_t, svn_client_ctx_t_, apr_pool_t_)' is deprecated (declared at /nix/store/rbppai2ac9kb0wrvhmar3s73s0v13zbc-subversion-1.9.1/include/subversion-1/svn_client.h:4374) [-Wdeprecated-declarations]
  svn_error_t *err = svn_client_resolved(svn_path_canonicalize( nurl.path().toUtf8(), subpool ), recurse,ctx,subpool);
                                                                                                                    ^
WARNING: Target "rshelllines" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
inline
checking for off_t... WARNING: Target "lns32" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rreccom" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "smetric" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
WARNING: Target "rneg" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
yes
checking for size_t... WARNING: Target "rpic" requests linking to directory "/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib".  Targets may link only to libraries.  CMake is dropping the item.
svn/CMakeFiles/kio_svn.dir/build.make:97: recipe for target 'svn/CMakeFiles/kio_svn.dir/svn.o' failed
make[2]: *_\* [svn/CMakeFiles/kio_svn.dir/svn.o] Error 1
CMakeFiles/Makefile2:126: recipe for target 'svn/CMakeFiles/kio_svn.dir/all' failed
make[1]: **\* [svn/CMakeFiles/kio_svn.dir/all] Error 2
Makefile:138: recipe for target 'all' failed
make: **\* [all] Error 2
builder for ‘/nix/store/qlvfzjp1brlip27vnqp434zb8hhbibxj-kdesdk-kioslaves-4.14.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/jsf9sa7dj0qfpq633bbsj0kx3dc597ic-kdesdk-4.14.3.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/pzx5jmlxih5q06vc9ir7jxp8z8b9b082-local-cmds’
building path(s) ‘/nix/store/zxg43jka3ql4aaj9m5yrzdbdgif8br9d-mdadm.conf’
building path(s) ‘/nix/store/c0xrawlmal83ggyj33gy65vzh9n06grz-mirrors-list’
building path(s) ‘/nix/store/hy09abp5h2rdfw288rxk3glfzd420ml3-my.cnf’
cannot build derivation ‘/nix/store/b81npdqnmpl3176a5mb1czvb4ylg2ndy-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/kpqzlr7y7iajdrbr7i0x8m5jwlqr9kjd-times32.exe’
building path(s) ‘/nix/store/xc16fyin54vxg345klk9k8w6rfqi1i40-trebuc32.exe’
building path(s) ‘/nix/store/hpxhxkanzygy1hg98hwcr4l24zgvk1bd-unit-console-getty.service-disabled’
cannot build derivation ‘/nix/store/rb1ibv8i3jfzhb34h3zlvmpgljli530h-nixos-system-subi-16.03pre69463.68bd8e4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rb1ibv8i3jfzhb34h3zlvmpgljli530h-nixos-system-subi-16.03pre69463.68bd8e4.drv’ failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10041
