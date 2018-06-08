From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.12 -> 2.1.13
Date: Fri, 08 Jun 2018 06:25:48 +0000
Message-ID: <41659.c395660794@nixpkgs.nixlore.dev>
In-Reply-To: <41659@nixpkgs.nixlore.dev>
References: <41659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41659#issuecomment-395660794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41659&attempt_id=8b777cd5-2cdb-425e-81cd-258413b109af)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13/lib/python2.7/site-packages/talloc.so
shrinking /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13/lib/libpytalloc-util.so.2.1.13
shrinking /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13/lib/libtalloc.so.2.1.13
shrinking /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13/lib/libtalloc-compat1-2.1.13.so
gzipping man pages under /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13/lib
patching script interpreter paths in /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13
checking for references to /build in /nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13...
/nix/store/907fgdqyw54p005b78lp4h44clr5n11g-talloc-2.1.13
```
