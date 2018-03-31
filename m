From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-themes: 3.22.15 -> 3.22.16
Date: Sat, 31 Mar 2018 10:27:50 +0000
Message-ID: <38198.c377683116@nixpkgs.nixlore.dev>
In-Reply-To: <38198@nixpkgs.nixlore.dev>
References: <38198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38198#issuecomment-377683116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38198&attempt_id=651ea028-e7ad-4939-9efb-d870ecb38964)

Attempted: mate.mate-themes

Partial log (click to expand)
```
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/whsyh46wr0zfkw420xcc8ffgahszsd80-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nfjkyviyyy9ly6hq1pj5wzy6qxmd491n-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bbqaq71xj30lggbbbf6calm3g7g56c02-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/07hymw37xy7qnimmnii1d2wsrsaz76yf-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ywwj5ly1714wl2n3yy08mfyjbmf69cck-mate-icon-theme-1.20.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2i4nnna5darx3gg385qcrzvwmqw9z3bw-mate-themes-3.22.16.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2i4nnna5darx3gg385qcrzvwmqw9z3bw-mate-themes-3.22.16.drv' failed
```
