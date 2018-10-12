From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Fri, 12 Oct 2018 21:20:08 +0000
Message-ID: <47965.c429465642@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429465642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=64f0d735-c19c-43a2-859c-f143b3bf8e33)

Attempted: zstd, borgbackup

Partial log (click to expand)
```
shrinking /nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7/lib/python3.6/site-packages/borg/crypto/low_level.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7/lib  /nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7
checking for references to /build in /nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7...
wrapping `/nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7/bin/borg'...
wrapping `/nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7/bin/borgfs'...
/nix/store/swwgkq0fi02qpx2n2cyj2cfv93lrfngm-zstd-1.3.6
/nix/store/1iy8082ziyj62acig6n4h6kskygapd6i-borgbackup-1.1.7
```
