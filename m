From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Fri, 17 Aug 2018 10:57:40 +0000
Message-ID: <45235.c413830660@nixpkgs.nixlore.dev>
In-Reply-To: <45235@nixpkgs.nixlore.dev>
References: <45235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45235#issuecomment-413830660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45235&attempt_id=7e9bad0c-4893-439c-93e4-9736a58b15ac)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/lib/libinproctrace.so
shrinking /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/bin/gdbserver
shrinking /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/bin/gdb
gzipping man pages under /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/lib  /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1
/nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1...
/nix/store/qcmzz759wggb6mkda18a7g1cafl2s8bd-gdb-8.1.1
```
