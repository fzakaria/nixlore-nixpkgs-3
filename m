From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: 2.30 -> 2.31.1
Date: Sun, 28 Oct 2018 09:23:49 +0000
Message-ID: <49324.c433689139@nixpkgs.nixlore.dev>
In-Reply-To: <49324@nixpkgs.nixlore.dev>
References: <49324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49324#issuecomment-433689139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49324&attempt_id=eeefee2e-f3d3-402b-8b3b-0023889dae31)

Attempted: binutils

Partial log (click to expand)
```
cannot build derivation '/nix/store/r726swq4907jv2sndy1fc66d4szdc0wn-swift-corefoundation.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/52w72f2d6fsc0b0vm69js65asiq73q5a-bootstrap-stage4-stdenv-darwin.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c8rxpzj02l2y3d62b5ys74kj847apjf3-bootstrap-stage4-stdenv-darwin.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d0pj01lg46hsijj6dzfk5kf97p8sbzyg-expand-response-params.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/93prc5akyq45l4c63nh7pjhwi0b36s1r-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j57s972ghn1x01mxaqljc1lrbkxk3cxp-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w7nknmbh5vz3wd89jqycxy3cmpi8gqfj-bison-3.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/0mgz18ramnx3r84sbw08mrspyjcmp7nl-binutils-2.31.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8wscyc8x146xan1dh7zhpf506mxfnrxn-binutils-wrapper-2.31.1.drv': 6 dependencies couldn't be built
error: build of '/nix/store/8wscyc8x146xan1dh7zhpf506mxfnrxn-binutils-wrapper-2.31.1.drv' failed
```
