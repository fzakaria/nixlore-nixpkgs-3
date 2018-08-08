From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 01:14:01 +0000
Message-ID: <44650.c411251923@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411251923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44650&attempt_id=fe4362c3-c149-4cb1-9887-a5faacac8425)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/lib/libr_crypto.so.2.8.0
shrinking /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/lib/libr_hash.so.2.8.0
shrinking /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/lib/libr_util.so.2.8.0
gzipping man pages under /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/lib  /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/bin
patching script interpreter paths in /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0
/nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0...
/nix/store/6bz150515jy2vivgw6syfwvxpa01b9lx-radare2-2.8.0
```
