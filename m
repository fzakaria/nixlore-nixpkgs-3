From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.greenclip compilation error
Date: Thu, 03 Jan 2019 18:13:12 +0000
Message-ID: <53336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53336
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
building '/nix/store/63fxxf6nl9jmshs2969sq2ifnycvqzkl-greenclip-3.2.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/6bhffy0gcpdmbjz7wdv0yxa5nii6l37r-ghc-8.4.4.
unpacking sources
unpacking source archive /nix/store/sf4kpfd6syd192kmdzxzfglyqvs5xwzw-greenclip-3.2.0.tar.gz
source root is greenclip-3.2.0
setting SOURCE_DATE_EPOCH to timestamp 1536047154 of file greenclip-3.2.0/greenclip.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/m2zivqcki4zz0cl9wrab76w3m8dvwx3x-greenclip-3.2.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/jfbqnggr8jl4zcgnrbn2pag65z4wfpax-greenclip-3.2.0-doc/share/doc/greenclip-3.2.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/86kmx16flgixkzf22gaga8lxdds2wiw2-ncurses-6.1-20181027/lib --extra-lib-dirs=/nix/store/frvzsnzrw8baq58vb2zhqjkrkm3x0pxc-gmp-6.1.2/lib --extra-include-dirs=/nix/store/kh9mpxh33h2avbhsbpkdx7i2adkbfybr-libXau-1.0.8-dev/include --extra-lib-dirs=/nix/store/kh9mpxh33h2avbhsbpkdx7i2adkbfybr-libXau-1.0.8-dev/lib --extra-include-dirs=/nix/store/r6nngi5af3s4vw6m8n0lvlfj6v1dixv2-xproto-7.0.31/include --extra-lib-dirs=/nix/store/r6nngi5af3s4vw6m8n0lvlfj6v1dixv2-xproto-7.0.31/lib --extra-lib-dirs=/nix/store/4v197z8x0mvyq172d0khlfw80nh0jz5r-libXau-1.0.8/lib --extra-include-dirs=/nix/store/gji3mcgl97kisd8l66cm6vj9cr9y5i8k-freetype-2.9-dev/include --extra-lib-dirs=/nix/store/gji3mcgl97kisd8l66cm6vj9cr9y5i8k-freetype-2.9-dev/lib --extra-include-dirs=/nix/store/ihy07jhs6i49m2lkv3yy603ijr6hsagn-zlib-1.2.11-dev/include --extra-lib-dirs=/nix/store/ihy07jhs6i49m2lkv3yy603ijr6hsagn-zlib-1.2.11-dev/lib --extra-lib-dirs=/nix/store/idq4dzxj0ylmh16vm3hyv25s2dz1w6kc-zlib-1.2.11/lib --extra-include-dirs=/nix/store/xmm15m3wlsg0hjlfmx7qzmi6j77x6p71-bzip2-1.0.6.0.1-dev/include --extra-lib-dirs=/nix/store/xmm15m3wlsg0hjlfmx7qzmi6j77x6p71-bzip2-1.0.6.0.1-dev/lib --extra-lib-dirs=/nix/store/9jbfkrz5zy807cqx3k70zjg9k5yvjpm0-bzip2-1.0.6.0.1/lib --extra-include-dirs=/nix/store/1yajxazqci15b972gkmys1fiqfwgbdvn-libpng-apng-1.6.35-dev/include --extra-lib-dirs=/nix/store/1yajxazqci15b972gkmys1fiqfwgbdvn-libpng-apng-1.6.35-dev/lib --extra-lib-dirs=/nix/store/29994qlqdyzg5xyfb27n02ih5m1kh5sz-libpng-apng-1.6.35/lib --extra-lib-dirs=/nix/store/g6gyndszrlr9abv0zicfa6rq68nd2yyz-freetype-2.9/lib --extra-include-dirs=/nix/store/hwfm045iglphyini2z498x3g719p0ddq-fontconfig-2.12.6-dev/include --extra-lib-dirs=/nix/store/hwfm045iglphyini2z498x3g719p0ddq-fontconfig-2.12.6-dev/lib --extra-lib-dirs=/nix/store/47zdhpkdpjsvxdhnr9dwi7xw72rnq3sr-fontconfig-2.12.6-lib/lib --extra-include-dirs=/nix/store/33gpk0fyv862hilhv3jjhlvnx71lmnvj-libX11-1.6.6-dev/include --extra-lib-dirs=/nix/store/33gpk0fyv862hilhv3jjhlvnx71lmnvj-libX11-1.6.6-dev/lib --extra-include-dirs=/nix/store/65523dbjz2px8r3pjysza8ds9cbdh6bi-libxcb-1.13.1-dev/include --extra-lib-dirs=/nix/store/65523dbjz2px8r3pjysza8ds9cbdh6bi-libxcb-1.13.1-dev/lib --extra-lib-dirs=/nix/store/9xk71lhs8i60z1yqaiawfbsgcw8sbm78-libxcb-1.13.1/lib --extra-include-dirs=/nix/store/fjhfcwa2iyrjllcca4cxpz41dcmg3ip9-kbproto-1.0.7/include --extra-lib-dirs=/nix/store/fjhfcwa2iyrjllcca4cxpz41dcmg3ip9-kbproto-1.0.7/lib --extra-lib-dirs=/nix/store/zdrapj59vk5wnm1fw6v0cj544pa9n5g5-libX11-1.6.6/lib --extra-include-dirs=/nix/store/xrfw6pxc9w039pkrbkkqmxkfhfkxjci0-libXt-1.1.5-dev/include --extra-lib-dirs=/nix/store/xrfw6pxc9w039pkrbkkqmxkfhfkxjci0-libXt-1.1.5-dev/lib --extra-include-dirs=/nix/store/ajghqqnl1xkd31p9l0pm54f2fkscdagi-libSM-1.2.2-dev/include --extra-lib-dirs=/nix/store/ajghqqnl1xkd31p9l0pm54f2fkscdagi-libSM-1.2.2-dev/lib --extra-include-dirs=/nix/store/chb5v51sb27fyxzz52xg36y7k951m036-libICE-1.0.9-dev/include --extra-lib-dirs=/nix/store/chb5v51sb27fyxzz52xg36y7k951m036-libICE-1.0.9-dev/lib --extra-lib-dirs=/nix/store/qd0al0dswsr97gxq59q74qx5xlwmc0kv-libICE-1.0.9/lib --extra-lib-dirs=/nix/store/4dvwkgwvc901w7df12rnhphbfxvy98pm-libSM-1.2.2/lib --extra-lib-dirs=/nix/store/richj97nh6s7kpadb897sh32khb88y9x-libXt-1.1.5/lib --extra-include-dirs=/nix/store/wnjlbramhi14avs3svmg7bpcx9jd9jy3-libXft-2.3.2-dev/include --extra-lib-dirs=/nix/store/wnjlbramhi14avs3svmg7bpcx9jd9jy3-libXft-2.3.2-dev/lib --extra-include-dirs=/nix/store/l95fhl8npm6si5r61yhq9r2pnnm499cx-libXrender-0.9.10-dev/include --extra-lib-dirs=/nix/store/l95fhl8npm6si5r61yhq9r2pnnm499cx-libXrender-0.9.10-dev/lib --extra-include-dirs=/nix/store/8nwnhv44hnibrrf3axv1p2z8yl8l4nbz-renderproto-0.11.1/include --extra-lib-dirs=/nix/store/8nwnhv44hnibrrf3axv1p2z8yl8l4nbz-renderproto-0.11.1/lib --extra-include-dirs=/nix/store/8nwnhv44hnibrrf3axv1p2z8yl8l4nbz-renderproto-0.11.1/include --extra-lib-dirs=/nix/store/8nwnhv44hnibrrf3axv1p2z8yl8l4nbz-renderproto-0.11.1/lib --extra-lib-dirs=/nix/store/ymfbmm2an13wc27aq7bnm109si6h95in-libXrender-0.9.10/lib --extra-lib-dirs=/nix/store/9fkxpn275yqiyz3lhd2i1w880yb68n0f-libXft-2.3.2/lib --extra-include-dirs=/nix/store/32r4l9sgfhpmxkmifxh91ff3bx822rax-libXext-1.3.3-dev/include --extra-lib-dirs=/nix/store/32r4l9sgfhpmxkmifxh91ff3bx822rax-libXext-1.3.3-dev/lib --extra-include-dirs=/nix/store/kh9mpxh33h2avbhsbpkdx7i2adkbfybr-libXau-1.0.8-dev/include --extra-lib-dirs=/nix/store/kh9mpxh33h2avbhsbpkdx7i2adkbfybr-libXau-1.0.8-dev/lib --extra-include-dirs=/nix/store/rmi1anrks6b5j7f319p47vvs70iz63p9-xextproto-7.3.0/include --extra-lib-dirs=/nix/store/rmi1anrks6b5j7f319p47vvs70iz63p9-xextproto-7.3.0/lib --extra-lib-dirs=/nix/store/f4vj3b4vsqyxwchkanbg9kvyg429qv3x-libXext-1.3.3/lib
Using Parsec parser
Configuring greenclip-3.2.0...
Dependency X11 >=1.6: using X11-1.9
Dependency base ==4.*: using base-4.11.1.0
Dependency binary -any: using binary-0.8.5.1
Dependency bytestring -any: using bytestring-0.10.8.2
Dependency directory -any: using directory-1.3.1.5
Dependency exceptions -any: using exceptions-0.10.0
Dependency hashable -any: using hashable-1.2.7.0
Dependency microlens -any: using microlens-0.4.9.1
Dependency microlens-mtl -any: using microlens-mtl-0.1.11.1
Dependency protolude -any: using protolude-0.2.2
Dependency text -any: using text-1.2.3.1
Dependency unix -any: using unix-2.7.2.2
Dependency vector -any: using vector-0.12.0.1
Dependency wordexp -any: using wordexp-0.2.2
Dependency x11 -any: using version 1.6.6
Dependency xcb -any: using version 1.13.1
Dependency xau -any: using version 1.0.8
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:1517:37 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configurePkgconfigPackages, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:587:7 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs:2:8 in main:Main
Setup: The pkg-config package 'xdmcp' is required but it could not be found.

builder for '/nix/store/63fxxf6nl9jmshs2969sq2ifnycvqzkl-greenclip-3.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/7hrnnxncpq5vs4zljpn6lmqhhdw06scz-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gl72dl0syh0d0sfag4mkv6wn2ibrp1w6-nixos-system-nixos-18.09.1829.0396345b794.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gl72dl0syh0d0sfag4mkv6wn2ibrp1w6-nixos-system-nixos-18.09.1829.0396345b794.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53336
