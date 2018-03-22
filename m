From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-22 -> 7.0.7-27
Date: Thu, 22 Mar 2018 22:37:09 +0000
Message-ID: <37650.c375480182@nixpkgs.nixlore.dev>
In-Reply-To: <37650@nixpkgs.nixlore.dev>
References: <37650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37650#issuecomment-375480182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37650&attempt_id=cf7809f5-4097-4217-9d3b-8ba05b12cf78)

Attempted: imagemagick7

Partial log (click to expand)
```
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4yxdvprqnypfv2mrbqi5khk8jw3f4c16-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hki2ig6iy3nj553a7jd79hxqxy77pjpk-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qdvm0rkb6vs3q78ixsb90v4kq6xxs3r1-imagemagick-7.0.7-27.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qdvm0rkb6vs3q78ixsb90v4kq6xxs3r1-imagemagick-7.0.7-27.drv' failed
```
