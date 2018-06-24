From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.0 -> 2.9.2
Date: Sun, 24 Jun 2018 05:42:54 +0000
Message-ID: <42493.c399731252@nixpkgs.nixlore.dev>
In-Reply-To: <42493@nixpkgs.nixlore.dev>
References: <42493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42493#issuecomment-399731252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42493&attempt_id=ff8af709-dfe9-4924-81c9-e44854ff3b53)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/bin/cbc-pillowfight
shrinking /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/bin/cbc
shrinking /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/lib/libcouchbase_libevent.so
shrinking /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/lib/libcouchbase.so.2.0.58
gzipping man pages under /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/lib  /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2/bin
patching script interpreter paths in /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2
checking for references to /build in /nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2...
/nix/store/2yb8mj6347fdkr3x4dxmlp28hin13j3p-libcouchbase-2.9.2
```
