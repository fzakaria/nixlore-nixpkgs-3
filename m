From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2
Date: Fri, 16 Nov 2018 05:13:24 +0000
Message-ID: <50444.c439284394@nixpkgs.nixlore.dev>
In-Reply-To: <50444@nixpkgs.nixlore.dev>
References: <50444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50444#issuecomment-439284394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50444&attempt_id=87bf45f8-c14b-4321-a739-fb41015fd5d9)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/bin/gdb
shrinking /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/lib/libinproctrace.so
gzipping man pages under /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/share/man/
strip is /nix/store/lif0pxvjk3f1whm0bgdcjj1kzisgwwpi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/lib  /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/bin
patching script interpreter paths in /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2
/nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hk2s2s8dhkjjdv01a29fiq4gxwpr4pyl-bash-4.4-p23/bin/bash"
/nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/hk2s2s8dhkjjdv01a29fiq4gxwpr4pyl-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2...
/nix/store/237mjaqzdrzhh1brlw3lgpin05xxj522-gdb-8.2
```
