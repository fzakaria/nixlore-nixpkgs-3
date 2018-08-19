From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.0 -> 6.5.1
Date: Sun, 19 Aug 2018 23:13:22 +0000
Message-ID: <45258.c414162864@nixpkgs.nixlore.dev>
In-Reply-To: <45258@nixpkgs.nixlore.dev>
References: <45258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45258#issuecomment-414162864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45258&attempt_id=7bc32309-351e-44bb-9f57-2d00c65f3484)

Attempted: yarp

Partial log (click to expand)
```
make[1]: Leaving directory '/build/ACE_wrappers/tests'
make[1]: Entering directory '/build/ACE_wrappers/tests'
touch .depend.Compiler_Features_14_Test

GNUmakefile: /build/ACE_wrappers/tests/GNUmakefile.Compiler_Features_14_Test MAKEFLAGS=w -j1 -l1 -- SHELL=/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/bash

g++ -fvisibility=hidden -fvisibility-inlines-hidden -Wnon-virtual-dtor -O3 -ggdb -pthread -fno-strict-aliasing -Wall -W -Wpointer-arith -pipe -D_GNU_SOURCE   -I/build/ACE_wrappers -D__ACE_INLINE__ -I..  -c -o .obj/Compiler_Features_14_Test.o /build/ACE_wrappers/tests/Compiler_Features_14_Test.cpp
building of '/nix/store/pjldcws4jnn8gpl9ax8xsf3z2cpn4hqf-ace-6.5.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/67l02q7ij5g0d0xjanan0q0jlklidk1k-yarp-2.3.70.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/67l02q7ij5g0d0xjanan0q0jlklidk1k-yarp-2.3.70.2.drv' failed
```
