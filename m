From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.0 -> 0.3.1
Date: Wed, 09 May 2018 11:22:10 +0000
Message-ID: <40215.c387707416@nixpkgs.nixlore.dev>
In-Reply-To: <40215@nixpkgs.nixlore.dev>
References: <40215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40215#issuecomment-387707416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40215&attempt_id=9758a865-2db8-48bf-8cb5-2183001da4c3)

Attempted: nix-pin

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gg4d6w9d1r9d8yp9l918n9ayxh9fxhkx-nix-pin-0.3.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg4d6w9d1r9d8yp9l918n9ayxh9fxhkx-nix-pin-0.3.1/bin
patching script interpreter paths in /nix/store/gg4d6w9d1r9d8yp9l918n9ayxh9fxhkx-nix-pin-0.3.1
/nix/store/gg4d6w9d1r9d8yp9l918n9ayxh9fxhkx-nix-pin-0.3.1/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/gg4d6w9d1r9d8yp9l918n9ayxh9fxhkx-nix-pin-0.3.1...
/nix/store/gg4d6w9d1r9d8yp9l918n9ayxh9fxhkx-nix-pin-0.3.1
```
