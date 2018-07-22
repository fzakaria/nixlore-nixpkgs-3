From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix on darwin
Date: Sun, 22 Jul 2018 23:46:20 +0000
Message-ID: <43988.c406906533@nixpkgs.nixlore.dev>
In-Reply-To: <43988@nixpkgs.nixlore.dev>
References: <43988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43988#issuecomment-406906533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43988&attempt_id=c4835c88-b3c5-43e8-8bba-058129c997be)

Attempted: mupdf

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hpgbir28njdginb3d2dcq6n4f1ja8bi5-mupdf-1.13.0-dev
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kjarpxkpwvy1640ijvc13qdhaimrq3yk-mupdf-1.13.0/lib
patching script interpreter paths in /nix/store/kjarpxkpwvy1640ijvc13qdhaimrq3yk-mupdf-1.13.0
gzipping man pages under /nix/store/93l2i80gzgk6aql4vv094d2q4i6vg6dd-mupdf-1.13.0-man/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/93l2i80gzgk6aql4vv094d2q4i6vg6dd-mupdf-1.13.0-man
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/p0nfiqqsjp1x5sq5vjkn47gf2krkrznc-mupdf-1.13.0-doc
/nix/store/4ndzkda7crk7dvq668jxrhkwjkw1ilhv-mupdf-1.13.0-bin
```
