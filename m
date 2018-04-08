From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: 0.11.0 -> 0.12.0
Date: Sun, 08 Apr 2018 05:10:45 +0000
Message-ID: <38598.c379521015@nixpkgs.nixlore.dev>
In-Reply-To: <38598@nixpkgs.nixlore.dev>
References: <38598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38598#issuecomment-379521015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38598&attempt_id=29578d7b-b154-475e-b476-579c7010344e)

Attempted: check

Partial log (click to expand)
```
make[1]: Leaving directory '/build/check-0.12.0/tests'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0
shrinking /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0/lib/libcheck.so.0.0.0
gzipping man pages under /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0/lib  /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0/bin
patching script interpreter paths in /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0
checking for references to /build in /nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0...
/nix/store/bdwgma9sxp88q9ah7ppir98m35q66qdh-check-0.12.0
```
