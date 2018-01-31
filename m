From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.0.1 -> 8.1
Date: Wed, 31 Jan 2018 23:09:50 +0000
Message-ID: <34471.r93118497@nixpkgs.nixlore.dev>
In-Reply-To: <34471@nixpkgs.nixlore.dev>
References: <34471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34471#pullrequestreview-93118497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34471)

Partial log (click to expand)
```
shrinking /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/bin/gdbserver
shrinking /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/bin/gdb
shrinking /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/bin/run
gzipping man pages under /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/lib  /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/bin
patching script interpreter paths in /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1
/nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1/bin/gcore: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1...
/nix/store/lrhybzjwrhciy869gsrnq31wr08h0ifn-gdb-8.1
```
