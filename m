From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 3.0.1 -> 3.1.0
Date: Tue, 27 Nov 2018 16:12:48 +0000
Message-ID: <51116.c442117473@nixpkgs.nixlore.dev>
In-Reply-To: <51116@nixpkgs.nixlore.dev>
References: <51116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51116#issuecomment-442117473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51116&attempt_id=0ff2dd7e-2edd-48fc-94a0-d4deed97cde5)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/lib/libr_crypto.so.3.1.0
shrinking /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/lib/libr_hash.so.3.1.0
shrinking /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/lib/libr_util.so.3.1.0
gzipping man pages under /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/lib  /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/bin
patching script interpreter paths in /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0
/nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0...
/nix/store/5b995wv1q6ahjki5hxalrdssccjx6y1g-radare2-3.1.0
```
