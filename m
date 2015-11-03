From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: mosh: v1.2.5 fails to build
Date: Tue, 03 Nov 2015 11:09:33 +0000
Message-ID: <10611.c153316681@nixpkgs.nixlore.dev>
In-Reply-To: <10611@nixpkgs.nixlore.dev>
References: <10611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10611#issuecomment-153316681
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/pull/672 got merged, perl-IO-Tty-1.12 seams to build succesfully now but mosh still fails.

cc @henrytill
```
post-installation fixup
gzipping man pages in /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12
stripping (with flags -S) in /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12/lib
strip: can't process non-object and non-archive file: /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12/lib/perl5/site_perl/5.20.2/darwin-2level/auto/IO/Tty/.packlist
strip: can't process non-object and non-archive file: /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12/lib/perl5/site_perl/5.20.2/darwin-2level/IO/Pty.pm
strip: can't process non-object and non-archive file: /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12/lib/perl5/site_perl/5.20.2/darwin-2level/IO/Tty/Constant.pm
strip: can't process non-object and non-archive file: /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12/lib/perl5/site_perl/5.20.2/darwin-2level/IO/Tty.pm
patching script interpreter paths in /nix/store/hdmqyh3bhf0iiz26rzah0z6z6n55svna-perl-IO-Tty-1.12
building path(s) ‘/nix/store/8nrqs944jhv3h0x200rdhm0brf1vxd8x-mosh-1.2.5’
unpacking sources
unpacking source archive /nix/store/b7zc807dj04n3yyvp9bpc4q87q43alzy-mosh-1.2.5.tar.gz
source root is mosh-1.2.5
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/8nrqs944jhv3h0x200rdhm0brf1vxd8x-mosh-1.2.5
checking for a BSD-compatible install... /nix/store/7wp5lq3v2njqqvd9wx1028z80q83bn34-coreutils-8.24/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/7wp5lq3v2njqqvd9wx1028z80q83bn34-coreutils-8.24/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking for clang option to accept ISO C89... none needed
checking whether clang understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of clang... none
checking whether we are using the GNU C++ compiler... yes
checking whether clang++ accepts -g... yes
checking dependency style of clang++... none
checking for ranlib... ranlib
checking for protoc... /nix/store/9j0gcxg81c66fsg74s4ilcmai1qv6lp9-protobuf-2.6.1/bin/protoc
checking for ar... ar
checking the archiver (ar) interface... ar
checking whether C compiler accepts -fno-strict-overflow... yes
checking whether C++ compiler accepts -fno-strict-overflow... yes
checking whether C compiler accepts -D_FORTIFY_SOURCE=2... yes
checking whether C++ compiler accepts -D_FORTIFY_SOURCE=2... yes
checking whether C compiler accepts -fstack-protector-all... yes
checking whether C++ compiler accepts -fstack-protector-all... yes
checking whether C compiler accepts -Wstack-protector... yes
checking whether C++ compiler accepts -Wstack-protector... yes
checking whether C compiler accepts --param ssp-buffer-size=1... yes
checking whether C++ compiler accepts --param ssp-buffer-size=1... yes
checking whether C compiler accepts -fPIE... yes
checking whether C++ compiler accepts -fPIE... yes
checking whether the linker accepts -fPIE -pie... no
checking whether the linker accepts -fPIE -Wl,-pie... yes
checking whether the linker accepts -Wl,-z,relro... no
checking whether C++ compiler accepts -fno-default-inline... no
checking whether C++ compiler accepts -pipe... yes
checking for library containing utempter_remove_record... no
configure: WARNING: Unable to find libutempter; utmp entries will not be made.
checking for library containing compress... -lz
checking for library containing socket... none required
checking for library containing inet_addr... none required
checking how to run the C preprocessor... clang -E
checking for grep that handles long lines and -e... /nix/store/xdg4rn8dprpkkzany58z61s0n8mvjszr-gnugrep-2.21/bin/grep
checking for egrep... /nix/store/xdg4rn8dprpkkzany58z61s0n8mvjszr-gnugrep-2.21/bin/grep -E
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking langinfo.h usability... yes
checking langinfo.h presence... yes
checking for langinfo.h... yes
checking limits.h usability... yes
checking limits.h presence... yes
checking for limits.h... yes
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking netdb.h usability... yes
checking netdb.h presence... yes
checking for netdb.h... yes
checking netinet/in.h usability... yes
checking netinet/in.h presence... yes
checking for netinet/in.h... yes
checking stddef.h usability... yes
checking stddef.h presence... yes
checking for stddef.h... yes
checking for stdint.h... (cached) yes
checking for inttypes.h... (cached) yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking sys/ioctl.h usability... yes
checking sys/ioctl.h presence... yes
checking for sys/ioctl.h... yes
checking sys/resource.h usability... yes
checking sys/resource.h presence... yes
checking for sys/resource.h... yes
checking sys/socket.h usability... yes
checking sys/socket.h presence... yes
checking for sys/socket.h... yes
checking for sys/stat.h... (cached) yes
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking termios.h usability... yes
checking termios.h presence... yes
checking for termios.h... yes
checking for unistd.h... (cached) yes
checking wchar.h usability... yes
checking wchar.h presence... yes
checking for wchar.h... yes
checking wctype.h usability... yes
checking wctype.h presence... yes
checking for wctype.h... yes
checking pty.h usability... no
checking pty.h presence... no
checking for pty.h... no
checking util.h usability... yes
checking util.h presence... yes
checking for util.h... yes
checking libutil.h usability... no
checking libutil.h presence... no
checking for libutil.h... no
checking paths.h usability... yes
checking paths.h presence... yes
checking for paths.h... yes
checking endian.h usability... no
checking endian.h presence... no
checking for endian.h... no
checking sys/endian.h usability... no
checking sys/endian.h presence... no
checking for sys/endian.h... no
checking utmpx.h usability... yes
checking utmpx.h presence... yes
checking for utmpx.h... yes
checking termio.h usability... no
checking termio.h presence... no
checking for termio.h... no
checking sys/uio.h usability... yes
checking sys/uio.h presence... yes
checking for sys/uio.h... yes
checking for stdbool.h that conforms to C99... yes
checking for _Bool... yes
checking for inline... inline
checking for int64_t... yes
checking for pid_t... yes
checking for C/C++ restrict keyword... __restrict
checking for size_t... yes
checking for ssize_t... yes
checking for uint16_t... yes
checking for uint32_t... yes
checking for uint64_t... yes
checking for uint8_t... yes
checking for uintptr_t... yes
checking vfork.h usability... no
checking vfork.h presence... no
checking for vfork.h... no
checking for fork... yes
checking for vfork... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking whether mbrtowc and mbstate_t are properly declared... yes
checking for gettimeofday... yes
checking for setrlimit... yes
checking for iswprint... yes
checking for memchr... yes
checking for memset... yes
checking for nl_langinfo... yes
checking for posix_memalign... yes
checking for setenv... yes
checking for setlocale... yes
checking for sigaction... yes
checking for socket... yes
checking for strchr... yes
checking for strdup... yes
checking for strncasecmp... yes
checking for strtok... yes
checking for strerror... yes
checking for strtol... yes
checking for wcwidth... yes
checking for cfmakeraw... yes
checking for pselect... yes
checking for getaddrinfo... yes
checking for getnameinfo... yes
checking for library containing clock_gettime... no
checking for pkg-config... /nix/store/hwi5wsri3ji74378irrig7s5m6paxp7q-pkg-config-0.28/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking for OPENSSL... yes
checking for TINFO... no
checking for TINFO... yes
checking whether forkpty is declared... no
checking for forkpty in -lutil... no
checking whether pipe2(..., O_CLOEXEC) is supported... no
checking whether FD_ISSET() argument is const... yes
checking whether __builtin_bswap64 is declared... no
checking whether __builtin_ctz is declared... no
checking whether mach_absolute_time is declared... yes
checking whether be64toh is declared... no
checking whether betoh64 is declared... no
checking whether OSSwapHostToBigInt64 is declared... yes
checking whether IP_MTU_DISCOVER is declared... no
checking whether IP_RECVTOS is declared... no
checking whether __STDC_ISO_10646__ is declared... no
configure: WARNING: C library doesn't advertise wchar_t is Unicode (OS X works anyway with workaround).
checking whether IUTF8 is declared... yes
checking for protobuf... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating src/crypto/Makefile
config.status: creating src/frontend/Makefile
config.status: creating src/network/Makefile
config.status: creating src/protobufs/Makefile
config.status: creating src/statesync/Makefile
config.status: creating src/terminal/Makefile
config.status: creating src/util/Makefile
config.status: creating scripts/Makefile
config.status: creating src/examples/Makefile
config.status: creating src/tests/Makefile
config.status: creating man/Makefile
config.status: creating conf/Makefile
config.status: creating config.h
config.status: executing depfiles commands
configure:  === Configuration results ===
configure: Version:             1.2.5
configure: c++ compiler:        clang++
configure: Warning CXXFLAGS:    -Wall
configure: Picky CXXFLAGS:
configure: Harden CFLAGS:        -fno-strict-overflow -D_FORTIFY_SOURCE=2 -fstack-protector-all -Wstack-protector --param ssp-buffer-size=1 -fPIE
configure:  =============================
building
make flags: SHELL=/nix/store/lqk1zn0p3b58x5fib175zi9nmz18r5g3-bash-4.3-p42/bin/bash
make  all-recursive
make[1]: Entering directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5'
Making all in src
make[2]: Entering directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src'
Making all in protobufs
make[3]: Entering directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
  GEN      userinput.pb.cc
  GEN      hostinput.pb.cc
  GEN      transportinstruction.pb.cc
make  all-am
make[4]: Entering directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
  CXX      userinput.pb.o
  CXX      hostinput.pb.o
  CXX      transportinstruction.pb.o
  AR       libmoshprotos.a
make[4]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
make[3]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/protobufs'
Making all in util
make[3]: Entering directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/util'
  CXX      locale_utils.o
  CXX      swrite.o
  CXX      select.o
  CXX      timestamp.o
  CXX      pty_compat.o
pty_compat.cc:42:10: fatal error: 'sys/stropts.h' file not found
#include <sys/stropts.h>
         ^
1 error generated.
Makefile:352: recipe for target 'pty_compat.o' failed
make[3]: *** [pty_compat.o] Error 1
make[3]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src/util'
Makefile:331: recipe for target 'all-recursive' failed
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5/src'
Makefile:378: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/g0/80z2tlp95k3gdmx68vhslfl80000gn/T/nix-build-mosh-1.2.5.drv-0/mosh-1.2.5'
Makefile:318: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/348zch7hhrr4abb6zslyc3lhqjjrj3pa-mosh-1.2.5.drv’ failed with exit code 2
error: build of ‘/nix/store/348zch7hhrr4abb6zslyc3lhqjjrj3pa-mosh-1.2.5.drv’ failed
```
