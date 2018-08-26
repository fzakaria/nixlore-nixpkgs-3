From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Staging next
Date: Sun, 26 Aug 2018 10:56:04 +0000
Message-ID: <45643.c416030055@nixpkgs.nixlore.dev>
In-Reply-To: <45643@nixpkgs.nixlore.dev>
References: <45643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45643#issuecomment-416030055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45643&attempt_id=ecf9c171-6020-4087-80e6-a0501ea12c03)

Attempted: makeWrapper

The following builds were skipped because they don't evaluate on x86_64-darwin: busybox, strace, sudo

Partial log (click to expand)
```
[ 31%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCInst.cpp.o
[ 31%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCInstPrinter.cpp.o
[ 31%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCInstrAnalysis.cpp.o
building of '/nix/store/i91d6rspjnk60yfxglk6bz9lz6dxv3kg-llvm-5.0.2.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/yp6s3409lw8wh7pr0kq425waigjwvzpw-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rxw1v9rj2vqp7ar1ssirfbzfi0g238mb-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ichywrxzdq5p5hm8a6mn6wd02z19skza-stdenv-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jfkr2pif609ga7jwzab4hh5y0wrldm4r-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hkgivhpibpk00pj1cccn4z26qj3z1afx-hook.drv': 2 dependencies couldn't be built
error: build of '/nix/store/hkgivhpibpk00pj1cccn4z26qj3z1afx-hook.drv' failed
```
