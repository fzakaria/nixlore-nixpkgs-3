From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_emacs:_25.3_=E2=86=92_26.1?=
Date: Mon, 28 May 2018 16:49:12 +0000
Message-ID: <41181.c392569210@nixpkgs.nixlore.dev>
In-Reply-To: <41181@nixpkgs.nixlore.dev>
References: <41181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41181#issuecomment-392569210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41181&attempt_id=005eca24-357b-49b2-8a3e-164b119cbbdf)

Attempted: emacs

Partial log (click to expand)
```
   Compiling filetime v0.1.15
   Compiling build_helper v0.1.0 (file:///build/rustc-1.25.0-src/src/build_helper)
   Compiling rustc_binaryen v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_binaryen)
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_llvm)
building of '/nix/store/04rc3rxknhf3gpxs0f4l37b6l7hh9kxi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jpc25qranb2dz8vxwf1n6dg594ssi8yc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b46kvcjs5n1c0wyb7f8f6kyfwlhcdi6j-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2cks397xgskkcf8n0llxgkhddsbxhlhk-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ixgxpgkqfrs6j5fpz4lgfd47aq1riiyj-emacs-26.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ixgxpgkqfrs6j5fpz4lgfd47aq1riiyj-emacs-26.1.drv' failed
```
