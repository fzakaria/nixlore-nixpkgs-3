From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.4.0 -> 2.5.0
Date: Wed, 11 Apr 2018 10:17:03 +0000
Message-ID: <38753.c380402027@nixpkgs.nixlore.dev>
In-Reply-To: <38753@nixpkgs.nixlore.dev>
References: <38753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38753#issuecomment-380402027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38753&attempt_id=5aed6ff4-05ce-4d25-ba6a-7bc36da06e89)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/lib/libr_asm.so.2.4.0
shrinking /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/lib/libr_anal.so.2.4.0
gzipping man pages under /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/lib  /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/bin
patching script interpreter paths in /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0
/nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0...
/nix/store/13knhhlyw0g896867a95k59j5dg9y92j-radare2-2.5.0
```
