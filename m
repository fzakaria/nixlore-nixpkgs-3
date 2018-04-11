From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.5 -> 2.8.6
Date: Wed, 11 Apr 2018 02:42:29 +0000
Message-ID: <38709.c380308606@nixpkgs.nixlore.dev>
In-Reply-To: <38709@nixpkgs.nixlore.dev>
References: <38709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38709#issuecomment-380308606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38709&attempt_id=18d12c47-998f-4c27-9795-bb0f9f6da6ae)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/bin/cbc-pillowfight
shrinking /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/bin/cbc
shrinking /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/lib/libcouchbase_libevent.so
shrinking /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/lib/libcouchbase.so.2.0.54
gzipping man pages under /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/share/man/
strip is /nix/store/b2lwxamjfzz2i0a42bh958pq0mv7fd2i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/lib  /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6/bin
patching script interpreter paths in /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6
checking for references to /build in /nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6...
/nix/store/4zjhfq0jnm70b0hwshp7h63cm8y0ah42-libcouchbase-2.8.6
```
