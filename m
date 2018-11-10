From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.0.9 -> 2018-11-04
Date: Sat, 10 Nov 2018 11:29:04 +0000
Message-ID: <49860.c437577336@nixpkgs.nixlore.dev>
In-Reply-To: <49860@nixpkgs.nixlore.dev>
References: <49860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49860#issuecomment-437577336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49860&attempt_id=7fb3fa4a-0536-4ee1-8928-d084a627495e)

Attempted: graphicsmagick

Partial log (click to expand)
```
shrinking /nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/bin/gm
gzipping man pages under /nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/lib  /nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/bin
patching script interpreter paths in /nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30
/nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/bin/GraphicsMagick-config: interpreter directive changed from "/bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
/nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/bin/GraphicsMagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
/nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30/bin/GraphicsMagick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/bz05mnzgipkkcvlr3l6avvh659ck7zrf-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30...
/nix/store/kh3pi565d5qcnv56ghqx9b1has0wprzn-graphicsmagick-1.3.30
```
