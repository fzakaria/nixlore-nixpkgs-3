From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 3.0.0 -> 3.0.1
Date: Sat, 10 Nov 2018 14:29:28 +0000
Message-ID: <50174.c437587736@nixpkgs.nixlore.dev>
In-Reply-To: <50174@nixpkgs.nixlore.dev>
References: <50174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50174#issuecomment-437587736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50174&attempt_id=b3419938-84dd-41ae-8a85-fb415e9b5871)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/lib/libr_bp.so.3.0.1
shrinking /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/lib/libr_lang.so.3.0.1
shrinking /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/lib/libr_asm.so.3.0.1
shrinking /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/lib/libr_bin.so.3.0.1
gzipping man pages under /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/lib  /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/bin
patching script interpreter paths in /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1
/nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g7439ym32ll8a80yvshzwkljw1mkraa4-radare2-3.0.1...
```
