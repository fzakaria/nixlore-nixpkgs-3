From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.11 -> 1.12
Date: Wed, 23 May 2018 03:56:55 +0000
Message-ID: <40955.c391212538@nixpkgs.nixlore.dev>
In-Reply-To: <40955@nixpkgs.nixlore.dev>
References: <40955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40955#issuecomment-391212538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40955&attempt_id=8a60b6ef-9626-4647-bd9b-d4369635ccec)

Attempted: redshift

Partial log (click to expand)
```
   Compiling std v0.0.0 (file:///build/rustc-1.25.0-src/src/libstd)
   Compiling compiler_builtins v0.0.0 (file:///build/rustc-1.25.0-src/src/rustc/compiler_builtins_shim)
   Compiling alloc_jemalloc v0.0.0 (file:///build/rustc-1.25.0-src/src/liballoc_jemalloc)
building of '/nix/store/1c19nsgvfgr56hc92f69m45h2micm0zr-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/0y1nm09lwgzvqn8kmf8pjyi6kbnr2yca-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g8qfxxi0jsbb5z5dlyvvxa8yd02xm6yp-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6wqrwkwhv2yv4634yw9w0s3pjvvkj6h6-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hl5906g3vvmpzmwplc1yli6pj4mds08b-geoclue-2.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qahm8gq4pgy8si833vd3wi9rkigdp3f4-redshift-1.12.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qahm8gq4pgy8si833vd3wi9rkigdp3f4-redshift-1.12.drv' failed
```
