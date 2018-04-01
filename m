From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lmdb: 0.9.21 -> 0.9.22
Date: Sun, 01 Apr 2018 08:42:15 +0000
Message-ID: <38289.c377772214@nixpkgs.nixlore.dev>
In-Reply-To: <38289@nixpkgs.nixlore.dev>
References: <38289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38289#issuecomment-377772214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38289&attempt_id=ebc65c50-59ad-4ffe-8af0-3d24f088a6c4)

Attempted: lmdb

Partial log (click to expand)
```
shrinking /nix/store/25lwpl9rpy4b1p1sf4vj7rlgj0wnwd9r-lmdb-0.9.22/lib/liblmdb.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/25lwpl9rpy4b1p1sf4vj7rlgj0wnwd9r-lmdb-0.9.22/lib
patching script interpreter paths in /nix/store/25lwpl9rpy4b1p1sf4vj7rlgj0wnwd9r-lmdb-0.9.22
checking for references to /build in /nix/store/25lwpl9rpy4b1p1sf4vj7rlgj0wnwd9r-lmdb-0.9.22...
shrinking RPATHs of ELF executables and libraries in /nix/store/lpxbzx1m6nf89c56968b2gcga37qji2r-lmdb-0.9.22-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpxbzx1m6nf89c56968b2gcga37qji2r-lmdb-0.9.22-dev/lib
patching script interpreter paths in /nix/store/lpxbzx1m6nf89c56968b2gcga37qji2r-lmdb-0.9.22-dev
checking for references to /build in /nix/store/lpxbzx1m6nf89c56968b2gcga37qji2r-lmdb-0.9.22-dev...
```
