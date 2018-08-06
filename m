From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Mon, 06 Aug 2018 19:06:20 +0000
Message-ID: <44564.c410818946@nixpkgs.nixlore.dev>
In-Reply-To: <44564@nixpkgs.nixlore.dev>
References: <44564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44564#issuecomment-410818946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44564&attempt_id=8ad2f9cb-e2e7-41d7-be81-e92daca4a5a1)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/bin/gdbserver
shrinking /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/bin/gdb
shrinking /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/lib/libinproctrace.so
gzipping man pages under /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/share/man/
strip is /nix/store/c28vjca15lhdf3ir9skykv2d95fhqjxl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/lib  /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1
/nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/p65fmkm7r8m1vrjfdlbfz57fycvfr6si-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1...
/nix/store/1685s57w50yl6wlszw26n76qp0f7hxrz-gdb-8.1.1
```
