From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Tue, 12 Jun 2018 20:25:15 +0000
Message-ID: <41894.c396721596@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-396721596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=d3fcc67b-6f83-4b9e-98e6-ea23b8d3b854)

Attempted: python

Partial log (click to expand)
```
cannot build derivation '/nix/store/m373xkxrbwanrjshxhb7kka38yf7j5v6-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/wdr9n5490bl9dzjpwn55k5y3wvan55ra-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/p05jh73qp2i6h9fsbjgy6imzsqah7j89-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cdprkbp31g9ihgm1p3wv433va9hf1lhx-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5bz6ql9sjbdjdv7w1fr2xlbnyqg282ng-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mnbrnipwisa6qw61px79yc9r66n2r1ix-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nv487i71h2bgyxd50q54bzprr10snyhj-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2ag8ihvkxk9bj5c0kmky0wjwjlqqk00f-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/2v2xq8psj2zmysk5ghh988972h691ml2-python-2.7.15.drv': 15 dependencies couldn't be built
error: build of '/nix/store/2v2xq8psj2zmysk5ghh988972h691ml2-python-2.7.15.drv' failed
```
