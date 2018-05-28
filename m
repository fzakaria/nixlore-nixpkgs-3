From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_emacs:_25.3_=E2=86=92_26.1?=
Date: Mon, 28 May 2018 17:49:30 +0000
Message-ID: <41181.c392577813@nixpkgs.nixlore.dev>
In-Reply-To: <41181@nixpkgs.nixlore.dev>
References: <41181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41181#issuecomment-392577813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41181&attempt_id=d0a67bb3-cadf-431e-819d-cf4be5cb7e9d)

Attempted: emacs

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/04rc3rxknhf3gpxs0f4l37b6l7hh9kxi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/jpc25qranb2dz8vxwf1n6dg594ssi8yc-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b46kvcjs5n1c0wyb7f8f6kyfwlhcdi6j-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2cks397xgskkcf8n0llxgkhddsbxhlhk-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ixgxpgkqfrs6j5fpz4lgfd47aq1riiyj-emacs-26.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ixgxpgkqfrs6j5fpz4lgfd47aq1riiyj-emacs-26.1.drv' failed
```
