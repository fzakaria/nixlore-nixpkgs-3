From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.5.0 -> 1.5.1
Date: Sat, 31 Mar 2018 01:39:15 +0000
Message-ID: <38156.c377656876@nixpkgs.nixlore.dev>
In-Reply-To: <38156@nixpkgs.nixlore.dev>
References: <38156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38156#issuecomment-377656876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38156&attempt_id=33c1ed70-e6b3-4b20-a578-63ea794d534e)

Attempted: rofi

Partial log (click to expand)
```
   Compiling rustc_const_eval v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_eval)
   Compiling rustc_allocator v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_allocator)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y04x0r06jimsrn8abwghdr7fnsh2bjpy-rofi-1.5.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y04x0r06jimsrn8abwghdr7fnsh2bjpy-rofi-1.5.1.drv' failed
```
