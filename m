From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.3.15 -> 1.3.16
Date: Fri, 13 Jul 2018 02:00:13 +0000
Message-ID: <43452.c404702840@nixpkgs.nixlore.dev>
In-Reply-To: <43452@nixpkgs.nixlore.dev>
References: <43452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43452#issuecomment-404702840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43452&attempt_id=8dbc1895-d698-43d8-9334-5400badc42db)

Attempted: tdb

Partial log (click to expand)
```
shrinking /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/bin/tdbdump
shrinking /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/bin/tdbrestore
shrinking /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/lib/libtdb.so.1.3.16
shrinking /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/lib/python2.7/site-packages/tdb.so
gzipping man pages under /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/lib  /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16/bin
patching script interpreter paths in /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16
checking for references to /build in /nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16...
/nix/store/y2bb55h7ln1q96pss46np3w90w77rp34-tdb-1.3.16
```
