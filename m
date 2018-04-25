From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Various work on broken packages
Date: Wed, 25 Apr 2018 06:34:13 +0000
Message-ID: <39465.c384175628@nixpkgs.nixlore.dev>
In-Reply-To: <39465@nixpkgs.nixlore.dev>
References: <39465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39465#issuecomment-384175628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39465&attempt_id=8d852087-16e4-492a-9c17-cc2f39a52b80)

Attempted: glibmm, gn, inkscape, libdvdnav, libmtp, live555, schroedinger

Partial log (click to expand)
```
   Compiling filetime v0.1.15
   Compiling build_helper v0.1.0 (file:///build/rustc-1.25.0-src/src/build_helper)
   Compiling rustc_binaryen v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_binaryen)
   Compiling rustc_llvm v0.0.0 (file:///build/rustc-1.25.0-src/src/librustc_llvm)
building of '/nix/store/7z1kx6f9q94aq3876p65hqq73xvvs2bs-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sg55rf815i9j35d0l9v1amzp33fifb7x-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f5x809wbl4gvfcnl5n6hc6qpzjk3f6hw-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v5dxh3f9566acsmswwl1wb31ng0xgdgi-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kz67r6yyvk4zdsk0nvzf2hw9diq4m8dx-inkscape-0.92.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/brklsyggy9f5c3r2pv4f31lsw451z958-live555-2018.02.28.drv', '/nix/store/h9qcbzxxbiz0zy3c9hwa0h234chfdj8d-gn.drv', '/nix/store/kz67r6yyvk4zdsk0nvzf2hw9diq4m8dx-inkscape-0.92.3.drv' failed
```
