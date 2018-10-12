From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Fri, 12 Oct 2018 21:21:38 +0000
Message-ID: <47965.c429466020@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429466020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=de90c642-7270-48b0-8860-be20d9aa009b)

Attempted: zstd, borgbackup

Partial log (click to expand)
```
shrinking /nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7/lib/python3.6/site-packages/borg/item.cpython-36m-aarch64-linux-gnu.so
gzipping man pages under /nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7/lib  /nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7/bin
patching script interpreter paths in /nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7
checking for references to /build in /nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7...
wrapping `/nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7/bin/borgfs'...
wrapping `/nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7/bin/borg'...
/nix/store/3m2n1nfcxq51r4n61akgv3sbav9dw5k4-zstd-1.3.6
/nix/store/z7v1czmm43qws120xl91bl1m4v77krf5-borgbackup-1.1.7
```
