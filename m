From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.5 -> 2.6.6
Date: Sun, 08 Jul 2018 05:51:53 +0000
Message-ID: <43181.c403264499@nixpkgs.nixlore.dev>
In-Reply-To: <43181@nixpkgs.nixlore.dev>
References: <43181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43181#issuecomment-403264499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43181&attempt_id=394ed705-8331-4729-9028-81db2f6ffd21)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wg7yzhcr54s92v68ym5lz2yl9jkb6qv-lynis-2.6.6
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wg7yzhcr54s92v68ym5lz2yl9jkb6qv-lynis-2.6.6/bin
patching script interpreter paths in /nix/store/0wg7yzhcr54s92v68ym5lz2yl9jkb6qv-lynis-2.6.6
/nix/store/0wg7yzhcr54s92v68ym5lz2yl9jkb6qv-lynis-2.6.6/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0wg7yzhcr54s92v68ym5lz2yl9jkb6qv-lynis-2.6.6...
/nix/store/0wg7yzhcr54s92v68ym5lz2yl9jkb6qv-lynis-2.6.6
```
