From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gperftools: 2.6.3 -> 2.7
Date: Fri, 08 Jun 2018 15:40:07 +0000
Message-ID: <41701.c395800910@nixpkgs.nixlore.dev>
In-Reply-To: <41701@nixpkgs.nixlore.dev>
References: <41701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41701#issuecomment-395800910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41701&attempt_id=c9926590-46ab-474d-80a1-43fb74a13918)

Attempted: gperftools

Partial log (click to expand)
```
shrinking /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/lib/libtcmalloc_debug.so.4.5.3
shrinking /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/lib/libtcmalloc.so.4.5.3
shrinking /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/lib/libtcmalloc_minimal_debug.so.4.5.3
shrinking /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/lib/libtcmalloc_minimal.so.4.5.3
gzipping man pages under /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/lib  /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7/bin
patching script interpreter paths in /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7
checking for references to /build in /nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7...
/nix/store/0klw0vsh5l2ylw75b3c5jpl34crcc1c7-gperftools-2.7
```
