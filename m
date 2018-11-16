From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1.1 -> 8.2
Date: Fri, 16 Nov 2018 06:12:00 +0000
Message-ID: <50444.c439292902@nixpkgs.nixlore.dev>
In-Reply-To: <50444@nixpkgs.nixlore.dev>
References: <50444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50444#issuecomment-439292902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50444&attempt_id=fc2dbf65-ad23-4d4f-9cfb-959e02e09c66)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/bin/gdb
shrinking /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/bin/run
gzipping man pages under /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/share/man/
strip is /nix/store/53d3iay2ywwsfl0jzwm8pw7g8729h10g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/lib  /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/bin
patching script interpreter paths in /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2
/nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/bin/gdb-add-index: interpreter directive changed from " /bin/sh" to "/nix/store/92wga5y76jxxwp60gkbsw1wlixlz7jqx-bash-4.4-p23/bin/sh"
/nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/92wga5y76jxxwp60gkbsw1wlixlz7jqx-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2...
/nix/store/lwz8rb8qv51mscxn9d8bg870mx6l9wks-gdb-8.2
```
