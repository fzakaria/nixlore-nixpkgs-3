From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Mon, 06 Aug 2018 21:21:36 +0000
Message-ID: <44564.c410856931@nixpkgs.nixlore.dev>
In-Reply-To: <44564@nixpkgs.nixlore.dev>
References: <44564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44564#issuecomment-410856931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44564&attempt_id=8951c218-0f88-4382-8f18-47574ae39431)

Attempted: gdb

Partial log (click to expand)
```
shrinking /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/bin/gdbserver
shrinking /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/bin/gdb
shrinking /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/bin/run
gzipping man pages under /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/share/man/
strip is /nix/store/9j0pcdyfj2lmp9p4532h9n8wzrj1ms8p-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/lib  /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1
/nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/cwdmzfgwa2263m5zpqhxlnyllgi6yzbx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1...
/nix/store/h2h91xqyfg6wrpbbzf3i30iiizmw6zzy-gdb-8.1.1
```
