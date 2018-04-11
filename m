From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.5 -> 2.8.6
Date: Wed, 11 Apr 2018 01:21:34 +0000
Message-ID: <38709.c380296189@nixpkgs.nixlore.dev>
In-Reply-To: <38709@nixpkgs.nixlore.dev>
References: <38709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38709#issuecomment-380296189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38709&attempt_id=27e38ef9-47ca-4e95-9dda-05327c452d75)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/bin/cbc
shrinking /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/bin/cbc-pillowfight
shrinking /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/bin/cbc-n1qlback
shrinking /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/bin/cbc-subdoc
shrinking /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/bin/cbc-proxy
gzipping man pages under /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/share/man/
strip is /nix/store/sfh1pwkz226kj57q8q9g63p9hwv53340-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/lib  /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6/bin
patching script interpreter paths in /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6
checking for references to /build in /nix/store/xjld5p2whridid3q4k40gmhgaxkdn3mb-libcouchbase-2.8.6...
```
