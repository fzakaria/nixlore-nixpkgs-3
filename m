From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages: add packages
Date: Tue, 20 Mar 2018 06:33:15 +0000
Message-ID: <37358.c374490886@nixpkgs.nixlore.dev>
In-Reply-To: <37358@nixpkgs.nixlore.dev>
References: <37358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37358#issuecomment-374490886
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37358&attempt_id=7e09cd18-df91-4df1-aa44-629d21bd0b11)

Attempted: idrisPackages.protobuf

Partial log (click to expand)
```
cannot build derivation '/nix/store/8j48rqml54gkshf6y1bv4llfqibhpxja-prelude-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xqvby13fl141cir4kqn82g7gl1avfl43-idris-1.2.0-with-packages.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a1vgv5rxbfgd27q3baahw4z5xwrkh35l-base-1.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y7i4g3xpvlck29bca37pfjyx0axxajrx-idris-1.2.0-with-packages.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lzg40c3nkw3cqwbdxma2rgx5zkgp5ry3-effects-1.2.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fiyslzwa1vm5yvh6j9iak997sbmnc5dc-idris-1.2.0-with-packages.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xg2a62yd8pla647w3yh3fjq2ic7z9y20-lightyear-2017-09-10.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2vdv5s93i59hajfy22306qh7bg18kd6n-idris-1.2.0-with-packages.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mxxx6zdif5p5cvfh80zhk9ivdjy2lhgl-protobuf-2017-08-12.drv': 3 dependencies couldn't be built
error: build of '/nix/store/mxxx6zdif5p5cvfh80zhk9ivdjy2lhgl-protobuf-2017-08-12.drv' failed
```
