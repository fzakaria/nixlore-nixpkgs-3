From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.2.4 -> 2.2.5
Date: Fri, 30 Mar 2018 16:46:00 +0000
Message-ID: <38124.c377567136@nixpkgs.nixlore.dev>
In-Reply-To: <38124@nixpkgs.nixlore.dev>
References: <38124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38124#issuecomment-377567136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38124&attempt_id=da54fdc9-b582-41d0-b827-e56b2b425e98)

Attempted: xpra

Partial log (click to expand)
```
   Compiling alloc_jemalloc v0.0.0 (file:///build/rustc-1.24.0-src/src/liballoc_jemalloc)
   Compiling libc v0.0.0 (file:///build/rustc-1.24.0-src/src/rustc/libc_shim)
   Compiling std_unicode v0.0.0 (file:///build/rustc-1.24.0-src/src/libstd_unicode)
   Compiling panic_abort v0.0.0 (file:///build/rustc-1.24.0-src/src/libpanic_abort)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z97wv2682mjz6bvgffwa3994ryav1vgs-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xg5l95yh0bvzvsadmh0pbb8i685cc9vn-xpra-2.2.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xg5l95yh0bvzvsadmh0pbb8i685cc9vn-xpra-2.2.5.drv' failed
```
