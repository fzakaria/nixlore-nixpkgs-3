From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 4.22 -> 4.23
Date: Sun, 17 Jun 2018 01:22:31 +0000
Message-ID: <42119.c397848247@nixpkgs.nixlore.dev>
In-Reply-To: <42119@nixpkgs.nixlore.dev>
References: <42119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42119#issuecomment-397848247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42119&attempt_id=92e7458a-dd5e-4d85-ade3-9088e4641d09)

Attempted: strace

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23
shrinking /nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23/bin/strace
gzipping man pages under /nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23/bin
patching script interpreter paths in /nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23
/nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23/bin/strace-graph: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g7d0b5cy74j6ma0i07lickdf2ngd59pa-perl-5.24.3/bin/perl"
/nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23/bin/strace-log-merge: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23...
/nix/store/lmq3wmwxpjkb1ivkypckbvjlgif974a3-strace-4.23
```
