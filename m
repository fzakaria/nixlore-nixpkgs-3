From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Sun, 12 Aug 2018 17:29:29 +0000
Message-ID: <44937.c412358528@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-412358528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44937&attempt_id=085ad45f-43c7-44e1-9ffc-b6e0d2038d6b)

Attempted: coreutils

Partial log (click to expand)
```
shrinking /nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29/libexec/coreutils/libstdbuf.so
shrinking /nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29/bin/coreutils
gzipping man pages under /nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29/share/man/
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29/libexec  /nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29/bin
checking for references to /build in /nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29...
shrinking RPATHs of ELF executables and libraries in /nix/store/byv3hyxyq0d1qqhq4frsrq3mdyz1qjix-coreutils-8.29-info
strip is /nix/store/gfgczbs0cy0blibb0acv39cayq7qbplg-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/byv3hyxyq0d1qqhq4frsrq3mdyz1qjix-coreutils-8.29-info...
/nix/store/f308qnvz5zz3qck0miz9hl1p6g0mj73y-coreutils-8.29
```
