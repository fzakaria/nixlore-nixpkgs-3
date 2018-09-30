From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.8.2 -> 1.8.3
Date: Sun, 30 Sep 2018 03:05:02 +0000
Message-ID: <47547.c425690459@nixpkgs.nixlore.dev>
In-Reply-To: <47547@nixpkgs.nixlore.dev>
References: <47547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47547#issuecomment-425690459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47547&attempt_id=ee1b9641-e2fd-49b0-ad51-6e2da647699b)

Attempted: lz4

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/g4468haap38gkfwrspmm9bccvvhbhlgp-lz4-1.8.3-dev/lib/pkgconfig/liblz4.pc' includedir to output /nix/store/g4468haap38gkfwrspmm9bccvvhbhlgp-lz4-1.8.3-dev
gzipping man pages under /nix/store/r4vqqbnh8sk3g0r5rm8gakp26sfzfgri-lz4-1.8.3/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4vqqbnh8sk3g0r5rm8gakp26sfzfgri-lz4-1.8.3/lib  /nix/store/r4vqqbnh8sk3g0r5rm8gakp26sfzfgri-lz4-1.8.3/bin
patching script interpreter paths in /nix/store/r4vqqbnh8sk3g0r5rm8gakp26sfzfgri-lz4-1.8.3
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4468haap38gkfwrspmm9bccvvhbhlgp-lz4-1.8.3-dev/lib
patching script interpreter paths in /nix/store/g4468haap38gkfwrspmm9bccvvhbhlgp-lz4-1.8.3-dev
/nix/store/r4vqqbnh8sk3g0r5rm8gakp26sfzfgri-lz4-1.8.3
```
