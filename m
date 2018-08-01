From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.15 -> 1.17
Date: Wed, 01 Aug 2018 07:57:15 +0000
Message-ID: <44296.c409485469@nixpkgs.nixlore.dev>
In-Reply-To: <44296@nixpkgs.nixlore.dev>
References: <44296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44296#issuecomment-409485469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44296&attempt_id=1e346180-a582-4e29-a5d1-2e7e67d5bbfa)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/lib/libgdbm.so.6.0.0
shrinking /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/bin/gdbm_load
shrinking /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/bin/gdbmtool
shrinking /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/bin/gdbm_dump
gzipping man pages under /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/lib  /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17/bin
patching script interpreter paths in /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17
checking for references to /build in /nix/store/galny2lv9jc84knfr9vaz70wp1zs86qj-gdbm-1.17...
```
