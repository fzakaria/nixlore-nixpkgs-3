From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 20:36:56 +0000
Message-ID: <37589.c375449072@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375449072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=2b50d6af-6c36-476e-82ec-5d2f8c5baac6)

Attempted: lilypond, guile_1_8

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/4yxdvprqnypfv2mrbqi5khk8jw3f4c16-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hki2ig6iy3nj553a7jd79hxqxy77pjpk-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qzbh4xvkcdb9gms1rzv04hzkzafis9jd-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sw1cc6walrikhz1n7vma4kkv94i636w8-lilypond-2.18.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/sw1cc6walrikhz1n7vma4kkv94i636w8-lilypond-2.18.2.drv' failed
```
