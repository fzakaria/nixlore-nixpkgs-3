From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.4.0 -> 2.5.0
Date: Wed, 11 Apr 2018 10:11:15 +0000
Message-ID: <38753.c380400460@nixpkgs.nixlore.dev>
In-Reply-To: <38753@nixpkgs.nixlore.dev>
References: <38753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38753#issuecomment-380400460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38753&attempt_id=62488503-ac1b-4c4f-989f-a6eced2db12e)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/lib/libr_bin.so.2.4.0
shrinking /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/lib/libr_reg.so.2.4.0
gzipping man pages under /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/lib  /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/bin
patching script interpreter paths in /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0
/nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-radare2-2.5.0.drv-0 in /nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0...
/nix/store/r4fj8q8vj2pwmavzgn2nqq43d3ilsrqv-radare2-2.5.0
```
