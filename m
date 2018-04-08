From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: 0.11.0 -> 0.12.0
Date: Sun, 08 Apr 2018 06:38:12 +0000
Message-ID: <38598.c379525002@nixpkgs.nixlore.dev>
In-Reply-To: <38598@nixpkgs.nixlore.dev>
References: <38598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38598#issuecomment-379525002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38598&attempt_id=ccc6177d-fe12-44dc-8f21-c2c799547d85)

Attempted: check

Partial log (click to expand)
```
make[1]: Leaving directory '/build/check-0.12.0/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0
shrinking /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0/lib/libcheck.so.0.0.0
gzipping man pages under /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0/lib  /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0/bin
patching script interpreter paths in /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0
checking for references to /build in /nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0...
/nix/store/vgpq8iv6h54as57yaiw1wfaf0ssgqjly-check-0.12.0
```
