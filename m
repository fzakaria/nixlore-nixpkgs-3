From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: make compatible with darwin
Date: Thu, 15 Feb 2018 10:59:49 +0000
Message-ID: <34973.c365893713@nixpkgs.nixlore.dev>
In-Reply-To: <34973@nixpkgs.nixlore.dev>
References: <34973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34973#issuecomment-365893713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34973&attempt_id=8ce1f244-3fd5-4ab5-8ccb-46abf204f823)

Partial log (click to expand)
```
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_save_analysis)
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_privacy)
   Compiling rustc_borrowck v0.0.0 (file:///build/rustc-1.22.1-src/src/librustc_borrowck)
building of '/nix/store/1vbyjba76gw7jcs9g5sqyb2bxsb0xpln-rustc-1.22.1.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/wjjfbzq8gfxgbd3f426j8syljcqjdsk1-cargo-0.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bvngc1qvckx0cm4lbcvjalnzi4bdy4dz-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qz927n9xsvifj2lh5hmy0cx8pwhkh5fh-djvulibre-3.5.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1d71rvq7ak5h3h136x12kgwlj2kmyipa-zathura-djvu-0.2.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7mlrr1fqjq3y4llb0w3gdiczfj1m1gmd-zathura-with-plugins-0.3.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7mlrr1fqjq3y4llb0w3gdiczfj1m1gmd-zathura-with-plugins-0.3.8.drv' failed
```
