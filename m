From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.4.0 -> 2.5.0
Date: Thu, 12 Apr 2018 21:34:49 +0000
Message-ID: <38873.c380951500@nixpkgs.nixlore.dev>
In-Reply-To: <38873@nixpkgs.nixlore.dev>
References: <38873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38873#issuecomment-380951500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38873&attempt_id=3d7de015-23d2-49c2-9059-95b7b706f45e)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/lib/libr_reg.so.2.5.0
shrinking /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/lib/libr2.so.2.5.0
gzipping man pages under /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/lib  /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/bin
patching script interpreter paths in /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0
/nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0/bin/ragg2-cc: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-radare2-2.5.0.drv-0 in /nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0...
/nix/store/pa0x6fich1wb1cqf2dd2p9965yc80fqn-radare2-2.5.0
```
