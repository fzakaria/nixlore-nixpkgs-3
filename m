From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darktable: Fix compilation on macOS
Date: Tue, 14 Aug 2018 10:48:33 +0000
Message-ID: <44922.c412831605@nixpkgs.nixlore.dev>
In-Reply-To: <44922@nixpkgs.nixlore.dev>
References: <44922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44922#issuecomment-412831605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44922&attempt_id=143bf2d8-514b-4d9f-bd7c-2da7edbd17b6)

Attempted: darktable

Partial log (click to expand)
```
[ 24%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/BDCE.cpp.o
[ 24%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/CallSiteSplitting.cpp.o
building of '/nix/store/wi3hcgvbsyrvka7xn4wyywzs6hw20064-rustc-1.27.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/diz81nm1ks1dia61aqbml8i2dsj8cxb0-cargo-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lpxmvj2v0bb8v6c4cgyqjj9lj4adxl90-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j5m7pisa4v1k0sqnr91ga8rpri4h1pf6-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dh6qqzphvbzz1w5z244pjw2z4xi5jwla-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cjflnclagcb73kvq7r0l4xbxm93y84ha-adwaita-icon-theme-3.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wzr7hi43shwvc5i97nfi0qr2rgm5z9bq-darktable-2.4.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/wzr7hi43shwvc5i97nfi0qr2rgm5z9bq-darktable-2.4.4.drv' failed
```
