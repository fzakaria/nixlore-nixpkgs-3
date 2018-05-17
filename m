From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.46 -> 0.1.48
Date: Thu, 17 May 2018 21:27:30 +0000
Message-ID: <40699.c390017667@nixpkgs.nixlore.dev>
In-Reply-To: <40699@nixpkgs.nixlore.dev>
References: <40699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40699#issuecomment-390017667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40699&attempt_id=8949b5a6-bb9c-4645-883d-039bc55a9449)

Attempted: gegl_0_3

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_errors)
   Compiling backtrace v0.3.5
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.25.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/4hr926a8lssn681j4wsp0ji4mnrznbgi-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/31aq3sgwplx6z3r7p77nybarfv14rclq-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwz2yc22ndlxz5p6jnxkk2hkgf4jyggx-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xgha6l8g42bch5m5zlh9pc2qsx2vrrf9-gegl-0.3.34.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xgha6l8g42bch5m5zlh9pc2qsx2vrrf9-gegl-0.3.34.drv' failed
```
