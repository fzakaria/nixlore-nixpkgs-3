From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: symlinkJoin all plugins
Date: Fri, 26 Oct 2018 09:47:56 +0000
Message-ID: <49141.c433352764@nixpkgs.nixlore.dev>
In-Reply-To: <49141@nixpkgs.nixlore.dev>
References: <49141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49141#issuecomment-433352764
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49141&attempt_id=e00d5a5a-2ac8-47a6-a3be-78067a7d60b3)

Attempted: zathura

Partial log (click to expand)
```
make[3]: Entering directory '/build/rustc-1.29.1-src/build/x86_64-unknown-linux-gnu/llvm/build'
[ 71%] Building CXX object lib/Target/ARM/Utils/CMakeFiles/LLVMARMUtils.dir/ARMBaseInfo.cpp.o
[ 71%] Linking CXX static library ../../../libLLVMARMUtils.a
building of '/nix/store/6c39p0vv61147bvjkirr78m3smm5qv3w-rustc-1.29.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/d2wgz3ka33z5fhlwy1s7ddib94mhx7ms-cargo-1.29.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/drlif3f2j65p0yzs64mq3ajvgc1qp5s2-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gd9lsz6v4jgwdr8l1hjzrzd2h05a4ini-djvulibre-3.5.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5bnxbhyki8kzi9bmzz91n8a8203hc2zn-zathura-djvu-0.2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yk1479rh9d8xva4fccgxfxczjarsf8yl-zathura-with-plugins-0.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yk1479rh9d8xva4fccgxfxczjarsf8yl-zathura-with-plugins-0.4.1.drv' failed
```
