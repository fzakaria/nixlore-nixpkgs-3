From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Sat, 07 Apr 2018 19:57:44 +0000
Message-ID: <38563.c379495188@nixpkgs.nixlore.dev>
In-Reply-To: <38563@nixpkgs.nixlore.dev>
References: <38563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38563#issuecomment-379495188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38563&attempt_id=1cade749-2b59-4f8e-bfa7-4bfe80504852)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/lib  /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1
checking for references to /build in /nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1...
/nix/store/r8kk2f955wjb39s4dx1wi8mwxxw69788-gdbm-1.14.1
```
