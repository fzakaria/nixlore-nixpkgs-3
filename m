From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 0.16 -> 1.0.3
Date: Thu, 01 Mar 2018 15:22:02 +0000
Message-ID: <35992.c369625915@nixpkgs.nixlore.dev>
In-Reply-To: <35992@nixpkgs.nixlore.dev>
References: <35992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35992#issuecomment-369625915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35992&attempt_id=c853fc36-01a4-4dc5-8e78-c9e1a5408b4a)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/re2c'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3
shrinking /nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3/bin/re2c
gzipping man pages under /nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3/bin
patching script interpreter paths in /nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3
checking for references to /build in /nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3...
/nix/store/wz4miswv3lq74ffdicffjy7bajqz92f4-re2c-1.0.3
```
