From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-ghc-travis: db63eb7f2ea -> 05926968f17
Date: Mon, 18 Jun 2018 20:37:13 +0000
Message-ID: <42171.c398187319@nixpkgs.nixlore.dev>
In-Reply-To: <42171@nixpkgs.nixlore.dev>
References: <42171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42171#issuecomment-398187319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42171&attempt_id=2d6ece36-a151-44fc-8d2c-22a8f985a07e)

Attempted: haskell.packages.ghc822.multi-ghc-travis, haskell.packages.ghc843.multi-ghc-travis

Partial log (click to expand)
```
/nix/store/2zz9xzrbr6j9f4sp8gswzxyhl2czq2vn-haskell-ci-0/bin is not in the
system search path.
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zz9xzrbr6j9f4sp8gswzxyhl2czq2vn-haskell-ci-0/lib  /nix/store/2zz9xzrbr6j9f4sp8gswzxyhl2czq2vn-haskell-ci-0/bin
patching script interpreter paths in /nix/store/2zz9xzrbr6j9f4sp8gswzxyhl2czq2vn-haskell-ci-0
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6d1b8my2j42ycpxdfycrh9bn61pp38jn-haskell-ci-0-doc
/nix/store/ccy0ir96w3c315xr0y3rf3pgy1jsg0m5-haskell-ci-0
/nix/store/2zz9xzrbr6j9f4sp8gswzxyhl2czq2vn-haskell-ci-0
```
