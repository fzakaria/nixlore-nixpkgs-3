From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_librsvg:_2.42.3_=E2=86=92_2.42.4?=
Date: Wed, 09 May 2018 02:58:31 +0000
Message-ID: <40197.c387605150@nixpkgs.nixlore.dev>
In-Reply-To: <40197@nixpkgs.nixlore.dev>
References: <40197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40197#issuecomment-387605150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40197&attempt_id=b94990e8-91c1-44a8-9426-15c098404a9d)

Attempted: librsvg

Partial log (click to expand)
```
cannot build derivation '/nix/store/2wv2lafxa1a8q41rw5nlk4fyjz16n76k-texlive-core-big.bin-2017.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/s08lfycaz4j2jxdqr2xlvcv3xvvdc8k3-graphviz-2.40.1.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/dbrg8zicrv2ks74ay9f5vvkfn9l4rhl0-texlive-combined-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pj4nwyclmax2wdjy18n4i165drzj91di-dblatex-0.3.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/48lappjvvvlnjdv56pwp3mnc9a5kmppp-vala-0.38.4.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/1cgnpd5kbmk3s68164w47bcjl7w7y63l-gtk-doc-1.28.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/frwpbl4p8755m0qlhnxj7s80sjvq94fm-gdk-pixbuf-2.36.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/b853lbh8bdf74gbm1mnryzfqywk0cr79-libgsf-1.14.42.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/wdrbwwkrivjxx4f174avagw5wykwi8ir-librsvg-2.42.4.drv': 18 dependencies couldn't be built
error: build of '/nix/store/wdrbwwkrivjxx4f174avagw5wykwi8ir-librsvg-2.42.4.drv' failed
```
