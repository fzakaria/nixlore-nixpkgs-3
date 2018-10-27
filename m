From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.12 -> 8.0.13
Date: Sat, 27 Oct 2018 11:11:31 +0000
Message-ID: <49234.c433611534@nixpkgs.nixlore.dev>
In-Reply-To: <49234@nixpkgs.nixlore.dev>
References: <49234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49234#issuecomment-433611534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49234&attempt_id=01834f03-8601-42c8-a5ba-1ad20f7092ed)

Attempted: mysql-workbench

Partial log (click to expand)
```
make[3]: Leaving directory '/build/rustc-1.30.0-src/build/x86_64-unknown-linux-gnu/llvm/build'
make[3]: Entering directory '/build/rustc-1.30.0-src/build/x86_64-unknown-linux-gnu/llvm/build'
[ 62%] Building CXX object lib/Target/X86/Utils/CMakeFiles/LLVMX86Utils.dir/X86ShuffleDecode.cpp.o
[ 62%] Linking CXX static library ../../../libLLVMX86Utils.a
building of '/nix/store/j1yzzw5jg9dpxlrcp5mj8awfgh755byb-rustc-1.30.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/amvxhnkmn7szrbgp5k6zrd9nrms8i7cj-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s45nfy009nwq82bh7k6440z6q1ga7d82-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vqhk2zgl0hiy6s1k22mnb54xjlzbxf55-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d7ra5f0sd5372am40i3a4xc669nil0kn-mysql-workbench-8.0.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d7ra5f0sd5372am40i3a4xc669nil0kn-mysql-workbench-8.0.13.drv' failed
```
