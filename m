From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Backport haskell backpack and profiling fixes
Date: Thu, 06 Sep 2018 16:58:09 +0000
Message-ID: <46163.c419167344@nixpkgs.nixlore.dev>
In-Reply-To: <46163@nixpkgs.nixlore.dev>
References: <46163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46163#issuecomment-419167344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46163&attempt_id=96cd2aba-0e5d-40a7-a9db-56a8fd05fd95)

Attempted: ghc, haskell.compiler.ghc861

Partial log (click to expand)
```
<<ghc: 1380788832 bytes, 115 GCs, 20721034/69141960 avg/max bytes residency (8 samples), 147M in use, 0.000 INIT (0.001 elapsed), 2.952 MUT (3.230 elapsed), 1.231 GC (1.312 elapsed) :ghc>>
"/nix/store/kd7w21i5namb6c18cj05cc0708rwz291-ghc-8.2.1-binary/bin/ghc" -hisuf hi -osuf  o -hcsuf hc -static  -H32m -O -Wall  -Iincludes -Iincludes/dist -Iincludes/dist-derivedconstants/header -Iincludes/dist-ghcconstants/header -package-db libraries/bootstrapping.conf  -this-unit-id ghc-8.2.2 -hide-all-packages -i -icompiler/backpack -icompiler/basicTypes -icompiler/cmm -icompiler/codeGen -icompiler/coreSyn -icompiler/deSugar -icompiler/ghci -icompiler/hsSyn -icompiler/iface -icompiler/llvmGen -icompiler/main -icompiler/nativeGen -icompiler/parser -icompiler/prelude -icompiler/profiling -icompiler/rename -icompiler/simplCore -icompiler/simplStg -icompiler/specialise -icompiler/stgSyn -icompiler/stranal -icompiler/typecheck -icompiler/types -icompiler/utils -icompiler/vectorise -icompiler/stage1/build -Icompiler/stage1/build -icompiler/stage1/build/./autogen -Icompiler/stage1/build/./autogen -Icompiler/. -Icompiler/parser -Icompiler/utils -Icompiler/stage1    -optP-include -optPcompiler/stage1/build/./autogen/cabal_macros.h -package-id base-4.10.0.0 -package-id deepseq-1.4.3.0 -package-id directory-1.3.0.2 -package-id process-1.6.1.0 -package-id bytestring-0.10.8.2 -package-id binary-0.8.5.1 -package-id time-1.8.0.2 -package-id containers-0.5.10.2 -package-id array-0.5.2.0 -package-id filepath-1.4.1.2 -package-id template-haskell-2.12.0.0 -package-id hpc-0.6.0.3 -package-id transformers-0.5.2.0 -package-id ghc-boot-8.2.2 -package-id ghc-boot-th-8.2.2 -package-id ghci-8.2.2 -package-id hoopl-3.10.2.2 -package-id unix-2.7.2.2 -package-id terminfo-0.4.1.0 -Wall -fno-warn-name-shadowing -this-unit-id ghc -XHaskell2010 -DSTAGE=1 -Rghc-timing   -no-user-package-db -rtsopts       -odir compiler/stage1/build -hidir compiler/stage1/build -stubdir compiler/stage1/build    -c compiler/specialise/SpecConstr.hs -o compiler/stage1/build/SpecConstr.o
building of '/nix/store/daw2rir4042bqcxvw0dqv98i8ff5bcil-ghc-8.2.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5kmphd7km5vcb6q96rx65djfpfjbib58-hscolour-1.24.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p3caxz831p2yh2ql5407fz3a5jrivw07-hscolour-1.24.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0da1mkg8rd5nv2092dfh2m5ay0b50bn8-mtl-2.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qs7ly6rgl0p8f3ghaz822ykl416d1gnr-happy-1.19.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3csp74gv9l8sxzibc1fkwzwlj1qrnij6-alex-3.2.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kgdggx7zaah123sslhpdp5n6d18ifwgm-ghc-8.6.0.20180810.drv': 4 dependencies couldn't be built
error: build of '/nix/store/802wif5k4qqqwhbdgpz5lmxc56lby9in-ghc-8.4.3.drv', '/nix/store/kgdggx7zaah123sslhpdp5n6d18ifwgm-ghc-8.6.0.20180810.drv' failed
```
