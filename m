From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.4 -> 2.9.5
Date: Wed, 03 Oct 2018 15:37:58 +0000
Message-ID: <47772.c426684164@nixpkgs.nixlore.dev>
In-Reply-To: <47772@nixpkgs.nixlore.dev>
References: <47772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47772#issuecomment-426684164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47772&attempt_id=7db45af3-8f4c-420e-baa4-b5ddf6b0704d)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/bin/cbc
shrinking /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/bin/cbc-n1qlback
shrinking /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/bin/cbc-pillowfight
shrinking /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/lib/libcouchbase_libevent.so
shrinking /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/lib/libcouchbase.so.2.0.61
gzipping man pages under /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/lib  /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5/bin
patching script interpreter paths in /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5
checking for references to /build in /nix/store/m5vyla41992z77s58pbi1ziwni1gnm7b-libcouchbase-2.9.5...
```
