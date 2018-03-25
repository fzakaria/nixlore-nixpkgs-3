From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ahoviewer: 1.4.9 -> 1.5.0; add useUnrar option
Date: Sun, 25 Mar 2018 17:03:48 +0000
Message-ID: <37657.c375985941@nixpkgs.nixlore.dev>
In-Reply-To: <37657@nixpkgs.nixlore.dev>
References: <37657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37657#issuecomment-375985941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37657&attempt_id=bcec1b42-7d6d-4fb0-acc1-dde710b56317)

Attempted: ahoviewer

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kgqw75m9man6hfhbmz5za0lnppdnw2wi-ahoviewer-1.5.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kgqw75m9man6hfhbmz5za0lnppdnw2wi-ahoviewer-1.5.0.drv' failed
```
