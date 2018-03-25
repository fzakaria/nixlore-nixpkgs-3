From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_3: 0.3.28 -> 0.3.30
Date: Sun, 25 Mar 2018 22:07:20 +0000
Message-ID: <37795.c376007569@nixpkgs.nixlore.dev>
In-Reply-To: <37795@nixpkgs.nixlore.dev>
References: <37795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37795#issuecomment-376007569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37795&attempt_id=e93b8286-f3c8-4584-879c-e4021f24d72b)

Attempted: gegl_0_3

Partial log (click to expand)
```
   Compiling flate2 v1.0.1
   Compiling rls-data v0.14.0
   Compiling syntax_pos v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bdf5vczw5h4fxh88z3015p6n0lxx95lz-gegl-0.3.30.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/bdf5vczw5h4fxh88z3015p6n0lxx95lz-gegl-0.3.30.drv' failed
```
