From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs: various fixes for extraPools
Date: Sat, 16 Jun 2018 07:52:03 +0000
Message-ID: <42091.c397795199@nixpkgs.nixlore.dev>
In-Reply-To: <42091@nixpkgs.nixlore.dev>
References: <42091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42091#issuecomment-397795199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42091&attempt_id=db8633c5-be07-469f-baa1-def2be2a3d36)

Attempted: zfs

Partial log (click to expand)
```
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fhkj06g73naah7zvrnyp0zy06lnx2wvi-zfs-user-0.7.9-lib/lib
patching script interpreter paths in /nix/store/fhkj06g73naah7zvrnyp0zy06lnx2wvi-zfs-user-0.7.9-lib
checking for references to /build in /nix/store/fhkj06g73naah7zvrnyp0zy06lnx2wvi-zfs-user-0.7.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/q210wv88bq9zp5zk8008ivd656l3rw9k-zfs-user-0.7.9-dev
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q210wv88bq9zp5zk8008ivd656l3rw9k-zfs-user-0.7.9-dev/lib
patching script interpreter paths in /nix/store/q210wv88bq9zp5zk8008ivd656l3rw9k-zfs-user-0.7.9-dev
checking for references to /build in /nix/store/q210wv88bq9zp5zk8008ivd656l3rw9k-zfs-user-0.7.9-dev...
/nix/store/l08qlisjabplfajpqsfi7qpjkh6hmrhk-zfs-user-0.7.9
```
