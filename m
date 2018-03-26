From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] links: 2.14 -> 2.15
Date: Mon, 26 Mar 2018 03:55:53 +0000
Message-ID: <37829.c376039642@nixpkgs.nixlore.dev>
In-Reply-To: <37829@nixpkgs.nixlore.dev>
References: <37829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37829#issuecomment-376039642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37829&attempt_id=f7a891a0-af59-40ff-9849-8936f1ddd101)

Attempted: links

Partial log (click to expand)
```
   Compiling rustc_allocator v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_allocator)
   Compiling rustc_typeck v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_typeck)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r22m84n210k0jsrgr2c0akqh6prv7aqg-links2-2.15.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r22m84n210k0jsrgr2c0akqh6prv7aqg-links2-2.15.drv' failed
```
