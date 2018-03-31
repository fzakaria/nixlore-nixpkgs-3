From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: rename strlcat/strlcpy to avoid conflicts, patch to fix w/musl
Date: Sat, 31 Mar 2018 05:52:37 +0000
Message-ID: <38176.c377668638@nixpkgs.nixlore.dev>
In-Reply-To: <38176@nixpkgs.nixlore.dev>
References: <38176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38176#issuecomment-377668638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38176&attempt_id=74deee81-ff86-44ac-bbb7-76f4a5d2bccb)

Attempted: icewm

Partial log (click to expand)
```
cannot build derivation '/nix/store/n35gwc3wrdhxh3whk5cmvggm9rk9vcsx-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/grvi8pypvgba2b0silx6nlv5m0lddnl3-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/98lnkfrm8gsvj2cr279rijf0ai8l9y05-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/lii6flg3718n81zg2fis8lrayn52jla0-jasper-2.0.14.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/93b7wf4kb8wp82hf1kkcb3wbpgab2mvr-cairo-1.14.10.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/rl3sx3qhmkv9fhza6sbcimqd4rc3dcq6-absolute_gir_path.patch.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8mzl2c7sjdhlpjkb5ig3s6vv25w0rkrb-gobject-introspection-1.56.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/hhxhys8i44lprfivmns1fpzrcyawpc1v-gdk-pixbuf-2.36.7.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/f3ra6yim9y3rnpmfmykr180qdfx2akdx-icewm-1.4.2.drv': 27 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f3ra6yim9y3rnpmfmykr180qdfx2akdx-icewm-1.4.2.drv' failed
```
