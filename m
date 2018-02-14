From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menu-cache: 1.0.2 -> 1.1.0
Date: Wed, 14 Feb 2018 03:44:32 +0000
Message-ID: <34895.c365487107@nixpkgs.nixlore.dev>
In-Reply-To: <34895@nixpkgs.nixlore.dev>
References: <34895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34895#issuecomment-365487107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34895&attempt_id=aabcd059-62e4-4d29-8b48-b884024f5ad2)

Partial log (click to expand)
```
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_lint)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_mir)
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_privacy)
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_save_analysis)
   Compiling rustc_borrowck v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_borrowck)
building of '/nix/store/1vbyjba76gw7jcs9g5sqyb2bxsb0xpln-rustc-1.22.1.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/wjjfbzq8gfxgbd3f426j8syljcqjdsk1-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bvngc1qvckx0cm4lbcvjalnzi4bdy4dz-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1v7k92w65mlgyy4gpd2p9n12g6bdr9x7-jgmenu-0.8.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1fvfp1sdfbsnfpkw27a4lfkyl0rls4m1-menu-cache-1.1.0.drv', '/nix/store/1v7k92w65mlgyy4gpd2p9n12g6bdr9x7-jgmenu-0.8.1.drv' failed
```
