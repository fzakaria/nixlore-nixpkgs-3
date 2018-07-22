From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.11.0 -> 1.13.0
Date: Sun, 22 Jul 2018 22:34:16 +0000
Message-ID: <43962.c406902317@nixpkgs.nixlore.dev>
In-Reply-To: <43962@nixpkgs.nixlore.dev>
References: <43962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43962#issuecomment-406902317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43962&attempt_id=b7d8da1b-2c49-4972-8917-0e9a3da2cd2c)

Attempted: rustup

Partial log (click to expand)
```
   Compiling compiler_builtins v0.0.0 (file:///build/rustc-1.27.0-src/src/rustc/compiler_builtins_shim)
   Compiling alloc_jemalloc v0.0.0 (file:///build/rustc-1.27.0-src/src/liballoc_jemalloc)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/dakhciw1l1sjg3aq3lsbi5zws5nbf6aw-rustc-1.27.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cgddwbffkzq2vkmrp4ja0r3h6skk9mxi-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s276wysyq0r79qr2x7nbiqqi0cpdm66l-rustup-1.13.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/s276wysyq0r79qr2x7nbiqqi0cpdm66l-rustup-1.13.0.drv' failed
```
