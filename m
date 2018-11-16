From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2
Date: Fri, 16 Nov 2018 04:42:03 +0000
Message-ID: <50444.c439280294@nixpkgs.nixlore.dev>
In-Reply-To: <50444@nixpkgs.nixlore.dev>
References: <50444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50444#issuecomment-439280294
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50444&attempt_id=0a454df7-774e-489a-9256-18a7568dd94f)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/bin/gdbserver
shrinking /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/bin/gdb
gzipping man pages under /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/lib  /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/bin
patching script interpreter paths in /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2
/nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2...
/nix/store/nn4l9848niswmrnl7m42x0pxhallppxl-gdb-8.2
```
