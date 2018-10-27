From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.9.5 -> 2.10.0
Date: Sat, 27 Oct 2018 14:58:04 +0000
Message-ID: <49271.c433627752@nixpkgs.nixlore.dev>
In-Reply-To: <49271@nixpkgs.nixlore.dev>
References: <49271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49271#issuecomment-433627752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49271&attempt_id=1d639fa8-aaae-44fd-a619-5f5cd39d35ba)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/bin/cbc-pillowfight
shrinking /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/bin/cbc
shrinking /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/lib/libcouchbase_libevent.so
shrinking /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/lib/libcouchbase.so.2.0.62
gzipping man pages under /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/lib  /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0/bin
patching script interpreter paths in /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0
checking for references to /build in /nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0...
/nix/store/6yaqaf7cim1qhccr2vqcf032kj8q3wv9-libcouchbase-2.10.0
```
