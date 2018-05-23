From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdd: 1.1 -> 1.2
Date: Wed, 23 May 2018 04:25:51 +0000
Message-ID: <40962.c391216261@nixpkgs.nixlore.dev>
In-Reply-To: <40962@nixpkgs.nixlore.dev>
References: <40962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40962#issuecomment-391216261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40962&attempt_id=84976745-9274-47fe-8ec8-e632a8fe2ced)

Attempted: pdd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2
gzipping man pages under /nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2/bin
patching script interpreter paths in /nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2
/nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2/bin/pdd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2...
wrapping `/nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2/bin/pdd'...
/nix/store/lz66lx9blbjyigwbqph1kakgs5yfrbld-pdd-1.2
```
