From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.5.0 -> 2.6.0
Date: Wed, 23 May 2018 15:11:04 +0000
Message-ID: <40977.c391383893@nixpkgs.nixlore.dev>
In-Reply-To: <40977@nixpkgs.nixlore.dev>
References: <40977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40977#issuecomment-391383893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40977&attempt_id=36d7ce43-d0b4-40f1-8607-a4466b0bd85d)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/lib/libr_hash.so.2.6.0
shrinking /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/lib/libr_debug.so.2.6.0
shrinking /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/lib/libr_bin.so.2.6.0
shrinking /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/lib/libr_fs.so.2.6.0
gzipping man pages under /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/lib  /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/bin
patching script interpreter paths in /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0
/nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lzh54jzl8nsw1vznc8lmy3wsgzn7s7kz-radare2-2.6.0...
```
