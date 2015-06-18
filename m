From: "PyroLagus" <PyroLagus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.xkbcommon does not build
Date: Thu, 18 Jun 2015 15:36:09 +0000
Message-ID: <8389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8389
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
codehero@wheatley ~ % nix-env -f "<nixpkgs>" -iA haskellPackages.xkbcommon                                                                                                                  :(
installing ‘haskell-xkbcommon-0.0.1’
these derivations will be built:
  /nix/store/nwkw3riiqhdxddw6blwkzsssa1rc00p3-haskell-xkbcommon-0.0.1.drv
building path(s) ‘/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1’
setupCompilerEnvironmentPhase
Build with /nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/8r94zcd96d4wpvpwcja4kglp2j68kfss-xkbcommon-0.0.1.tar.gz
source root is xkbcommon-0.0.1
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-xkbcommon-0.0.1.drv-3/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-xkbcommon-0.0.1.drv-3/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-xkbcommon-0.0.1.drv-3/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/lib/ghc-7.10.1/xkbcommon-0.0.1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring xkbcommon-0.0.1...
Dependency base <5: using base-4.8.0.0
Dependency bytestring -any: using bytestring-0.10.6.0
Dependency cpphs -any: using cpphs-1.19
Dependency data-flags -any: using data-flags-0.0.3.1
Dependency filepath -any: using filepath-1.4.0.0
Dependency process -any: using process-1.2.3.0
Dependency storable-record -any: using storable-record-0.0.3
Dependency template-haskell -any: using template-haskell-2.10.0.0
Dependency text -any: using text-1.2.1.1
Dependency transformers -any: using transformers-0.4.2.0
Dependency unix -any: using unix-2.7.1.0
Dependency xkbcommon -any: using xkbcommon-0.0.1
Using Cabal-1.22.2.0 compiled by ghc-7.10
Using compiler: ghc-7.10.1
Using install prefix:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1
Binaries installed in:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/bin
Libraries installed in:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/lib/ghc-7.10.1/xkbcommon-0.0.1
Private binaries installed in:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/libexec
Data files installed in:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/share/x86_64-linux-ghc-7.10.1/xkbcommon-0.0.1
Documentation installed in:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/share/doc/x86_64-linux-ghc-7.10.1/xkbcommon-0.0.1
Configuration files installed in:
/nix/store/plhwmf92c9ydydl8jmrfd9yghrqpjrvg-haskell-xkbcommon-0.0.1/etc
No alex found
Using ar found on system at:
/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/ar
No c2hs found
Using cpphs version 1.19 found on system at:
/nix/store/8mkh0b8dfzvy3zy0qwdb5wfg48l8hang-haskell-cpphs-1.19/bin/cpphs
Using gcc version 4.8.4 given by user at:
/nix/store/ylj1q31a7x3pvcraxk60dyv9y4wmwcrc-gcc-wrapper-4.8.4/bin/gcc
Using ghc version 7.10.1 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/ghc
Using ghc-pkg version 7.10.1 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.16.0 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/bc84hdk730zcdm1c9s5yf2ahpvm51lzp-ghc-7.10.1/bin/hsc2hs
Using hscolour version 1.22 found on system at:
/nix/store/g6mfdhbmwm0499n88bnzd32y96gmnfn9-hscolour-1.23/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/ylj1q31a7x3pvcraxk60dyv9y4wmwcrc-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.23 found on system at:
/nix/store/yxg5zsjxp1l16xk7r23rayyc18fkxynk-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar
No uhc found
Setup: Missing dependency on a foreign library:
* Missing C library: xkbcommon
This problem can usually be solved by installing the system package that
provides this library (you may need the "-dev" version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.
builder for ‘/nix/store/nwkw3riiqhdxddw6blwkzsssa1rc00p3-haskell-xkbcommon-0.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/nwkw3riiqhdxddw6blwkzsssa1rc00p3-haskell-xkbcommon-0.0.1.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8389
