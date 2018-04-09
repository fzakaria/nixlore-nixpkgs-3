From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 16:14:17 +0000
Message-ID: <38642.c379807705@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379807705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=69f8363c-8612-4311-890b-b32ecd57e9c6)

Attempted: guake

Partial log (click to expand)
```
   Compiling backtrace v0.3.5
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/bzr13jd878mp4xiqphm4xaiv2is7ahpj-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/lh4l2qc5xqqidx67w29qxjn9ngsx5yqv-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/97yg625dv9dy3x6vgq2j50vgqkb5hw1h-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/alx3ip58r99vc6hd5dw05h7d8l3hh294-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/737a6rw2975p9n9080p811rnhdx56gg0-guake-3.0.5.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/737a6rw2975p9n9080p811rnhdx56gg0-guake-3.0.5.drv' failed
```
