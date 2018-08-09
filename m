From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: fix Libsystem compatibility for macOS 10.14
Date: Thu, 09 Aug 2018 00:43:30 +0000
Message-ID: <43140.c411600244@nixpkgs.nixlore.dev>
In-Reply-To: <43140@nixpkgs.nixlore.dev>
References: <43140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43140#issuecomment-411600244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43140&attempt_id=d02ffe86-9de2-4e12-b87b-b2427a5a6467)

Attempted: stdenv

Partial log (click to expand)
```
Scanning dependencies of target LLVMGlobalISel
[ 18%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/CallLowering.cpp.o
[ 18%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/IRTranslator.cpp.o
[ 18%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/InstructionSelect.cpp.o
building of '/nix/store/9y0adcgmk53xfmxs936x5wd694f80dj7-llvm-5.0.2.drv' timed out after 1200 seconds
cannot build derivation '/nix/store/3n2l2a541fwmbbl8gxnaqfxa8zd784rf-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s8819pnh3bia3hj243p6ixmn80gcsbwc-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7xfwp6zh0q5cjvq4zvh1ax131dzf2sj4-clang-wrapper-5.0.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9wszbnfybg7s9cg5pw08pv336hby0apy-stdenv-darwin.drv': 4 dependencies couldn't be built
error: build of '/nix/store/9wszbnfybg7s9cg5pw08pv336hby0apy-stdenv-darwin.drv' failed
```
