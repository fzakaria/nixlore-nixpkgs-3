From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_{38,39}: unconditionally set triples, not just w/musl
Date: Sat, 23 Jun 2018 23:00:29 +0000
Message-ID: <42463.c399715997@nixpkgs.nixlore.dev>
In-Reply-To: <42463@nixpkgs.nixlore.dev>
References: <42463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42463#issuecomment-399715997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42463&attempt_id=208499e0-f985-49fd-9808-5916c086e47c)

Attempted: tests.cc-wrapper-libcxx-39, tests.cc-wrapper-clang-39

Partial log (click to expand)
```
[ 24%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCSchedule.cpp.o
[ 24%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCSection.cpp.o
[ 24%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCSectionCOFF.cpp.o
[ 24%] Building CXX object lib/MC/CMakeFiles/LLVMMC.dir/MCSectionELF.cpp.o
building of '/nix/store/qmsa2jjfh06cbgzv4yfy3zdy012q3xgq-llvm-3.9.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/68widzyibfv7c9fg92x84pw1mfp6wyrs-clang-3.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jd312hjd66zfzbzfbbd1kwgicckmsz4z-clang-wrapper-3.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bdr5f8nydz92skgmqf6y4zdyqjsz7x79-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f7ll2xdmbqc52c8cfk4xcbsfrcna3r3x-cc-wrapper-test.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f7ll2xdmbqc52c8cfk4xcbsfrcna3r3x-cc-wrapper-test.drv' failed
```
