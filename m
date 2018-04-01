From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.21 -> 0.9.22
Date: Sun, 01 Apr 2018 08:41:48 +0000
Message-ID: <38289.c377772196@nixpkgs.nixlore.dev>
In-Reply-To: <38289@nixpkgs.nixlore.dev>
References: <38289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38289#issuecomment-377772196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38289&attempt_id=07e1d0d8-9e69-4962-a5b9-c0a68fd61fa2)

Attempted: lmdb

Partial log (click to expand)
```
shrinking /nix/store/kr0vn4gkbpj195bd0hmxlripy9b7g06a-lmdb-0.9.22/lib/liblmdb.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kr0vn4gkbpj195bd0hmxlripy9b7g06a-lmdb-0.9.22/lib
patching script interpreter paths in /nix/store/kr0vn4gkbpj195bd0hmxlripy9b7g06a-lmdb-0.9.22
checking for references to /build in /nix/store/kr0vn4gkbpj195bd0hmxlripy9b7g06a-lmdb-0.9.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/9inklrlj09wvz3p8k1h24w588jrx1lrg-lmdb-0.9.22-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9inklrlj09wvz3p8k1h24w588jrx1lrg-lmdb-0.9.22-dev/lib
patching script interpreter paths in /nix/store/9inklrlj09wvz3p8k1h24w588jrx1lrg-lmdb-0.9.22-dev
checking for references to /build in /nix/store/9inklrlj09wvz3p8k1h24w588jrx1lrg-lmdb-0.9.22-dev...
```
