From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.1 -> 0.3.4
Date: Tue, 19 Jun 2018 11:14:28 +0000
Message-ID: <42219.c398363085@nixpkgs.nixlore.dev>
In-Reply-To: <42219@nixpkgs.nixlore.dev>
References: <42219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42219#issuecomment-398363085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42219&attempt_id=2d6555c4-b287-4a62-8473-921e18d27df2)

Attempted: nix-pin

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g076vng9mnz2zm9c3yn3n4pw8dzynpjx-nix-pin-0.3.4
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g076vng9mnz2zm9c3yn3n4pw8dzynpjx-nix-pin-0.3.4/bin
patching script interpreter paths in /nix/store/g076vng9mnz2zm9c3yn3n4pw8dzynpjx-nix-pin-0.3.4
/nix/store/g076vng9mnz2zm9c3yn3n4pw8dzynpjx-nix-pin-0.3.4/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/yxzy33fw61kj9ljk30i5qyjrv3pax0kc-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/g076vng9mnz2zm9c3yn3n4pw8dzynpjx-nix-pin-0.3.4...
/nix/store/g076vng9mnz2zm9c3yn3n4pw8dzynpjx-nix-pin-0.3.4
```
