From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.8.0 -> 0.8.2
Date: Tue, 20 Mar 2018 00:25:48 +0000
Message-ID: <37394.c374430841@nixpkgs.nixlore.dev>
In-Reply-To: <37394@nixpkgs.nixlore.dev>
References: <37394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37394#issuecomment-374430841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37394&attempt_id=fbf657fb-d158-4d01-ade0-2d1a738174a0)

Attempted: kitty

Partial log (click to expand)
```
   Compiling backtrace v0.3.4
   Compiling proc_macro v0.0.0 (file:///build/rustc-1.24.0-src/src/libproc_macro)
   Compiling rustc_const_math v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_const_math)
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.24.0-src/src/libsyntax_ext)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cnczq0mh63h9si39h1901qbhprypzxpa-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/95qjcs8q7c4z72bc45b5r2qvrwsxxxjf-kitty-0.8.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/95qjcs8q7c4z72bc45b5r2qvrwsxxxjf-kitty-0.8.2.drv' failed
```
