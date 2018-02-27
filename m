From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.7.6 -> 2.8.4
Date: Tue, 27 Feb 2018 05:40:28 +0000
Message-ID: <35770.c368754055@nixpkgs.nixlore.dev>
In-Reply-To: <35770@nixpkgs.nixlore.dev>
References: <35770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35770#issuecomment-368754055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35770&attempt_id=d3fd7ebf-1133-40f5-8a35-885a65687f25)

Partial log (click to expand)
```
shrinking /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/bin/cbc-pillowfight
shrinking /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/bin/cbc
shrinking /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/lib/libcouchbase_libevent.so
shrinking /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/lib/libcouchbase.so.2.0.52
gzipping man pages under /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/lib  /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4/bin
patching script interpreter paths in /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4
checking for references to /build in /nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4...
/nix/store/h6qyrp0sizkghqqdaaaglmi4j1insx33-libcouchbase-2.8.4
```
