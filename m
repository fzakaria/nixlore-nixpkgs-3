From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.4 -> 2.9.5
Date: Wed, 03 Oct 2018 15:38:43 +0000
Message-ID: <47772.c426684490@nixpkgs.nixlore.dev>
In-Reply-To: <47772@nixpkgs.nixlore.dev>
References: <47772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47772#issuecomment-426684490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47772&attempt_id=bc56c351-ced5-48a7-b509-763cbdea9219)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/bin/cbc-n1qlback
shrinking /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/bin/cbc-pillowfight
shrinking /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/bin/cbc
shrinking /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/lib/libcouchbase_libevent.so
shrinking /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/lib/libcouchbase.so.2.0.61
gzipping man pages under /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/lib  /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5/bin
patching script interpreter paths in /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5
checking for references to /build in /nix/store/1idr89na801amcivxrm26y4arcjbzwn3-libcouchbase-2.9.5...
```
