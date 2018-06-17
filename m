From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.171 -> 0.172
Date: Sun, 17 Jun 2018 03:06:12 +0000
Message-ID: <42120.c397851430@nixpkgs.nixlore.dev>
In-Reply-To: <42120@nixpkgs.nixlore.dev>
References: <42120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42120#issuecomment-397851430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42120&attempt_id=a90d1424-554a-4785-af4d-33a5886f94a6)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/lib/elfutils/libebl_i386-0.172.so
shrinking /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/lib/libasm-0.172.so
shrinking /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/lib/libdw-0.172.so
shrinking /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/lib/libelf-0.172.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/lib  /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/bin
patching script interpreter paths in /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172
/nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172...
/nix/store/i92frzkxlyd1x086v3d786c1bpiz9kdw-elfutils-0.172
```
