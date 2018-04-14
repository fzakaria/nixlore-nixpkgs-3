From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-pixeled: 1.1.0 -> 1.2.0
Date: Sat, 14 Apr 2018 22:56:46 +0000
Message-ID: <38951.c381366593@nixpkgs.nixlore.dev>
In-Reply-To: <38951@nixpkgs.nixlore.dev>
References: <38951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38951#issuecomment-381366593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38951&attempt_id=d70d05d3-6a63-4cff-9a49-ada1701ba957)

Attempted: i3lock-pixeled

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/2cckfzwyxm9jfkx2an9xyx7f790kmvy7-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fikg89s4phgsdy6n3rj5fbkgbfyry5nm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sz7cph7sv8iv7kmyb5036imnkk8qlmmv-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/505a4v1qw6izn4w7r4c81k6vdgqmv57m-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vhik3bvvv33xy8vnzcz1bajqhzvg2hq6-i3lock-pixeled-1.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vhik3bvvv33xy8vnzcz1bajqhzvg2hq6-i3lock-pixeled-1.2.0.drv' failed
```
