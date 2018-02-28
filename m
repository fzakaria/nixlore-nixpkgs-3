From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reiser4progs: 1.1.0 -> 1.2.1
Date: Wed, 28 Feb 2018 17:17:21 +0000
Message-ID: <35995.c369312802@nixpkgs.nixlore.dev>
In-Reply-To: <35995@nixpkgs.nixlore.dev>
References: <35995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35995#issuecomment-369312802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35995&attempt_id=eee883ca-24c7-4ecd-a871-7044e14a6cd7)

Partial log (click to expand)
```
shrinking /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/lib/librepair-1.2.so.1.0.0
shrinking /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/lib/libreiser4-minimal-1.2.so.1.0.0
/nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1
shrinking /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/lib/libreiser4-1.2.so.1.0.0
gzipping man pages under /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/lib  /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/sbin
patching script interpreter paths in /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1
checking for references to /build in /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1...
moving /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/sbin/* to /nix/store/2m1drrfvx6scgwsbsp1hz1bkxgw3cr6q-reiser4progs-1.2.1/bin
```
