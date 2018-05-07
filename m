From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mydumper: 0.9.3 -> 0.9.5
Date: Mon, 07 May 2018 08:48:09 +0000
Message-ID: <40085.c387000727@nixpkgs.nixlore.dev>
In-Reply-To: <40085@nixpkgs.nixlore.dev>
References: <40085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40085#issuecomment-387000727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40085&attempt_id=4d5bfd62-056c-4e23-864a-77a570e33bdb)

Attempted: mydumper

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5
shrinking /nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5/bin/mydumper
shrinking /nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5/bin/myloader
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5/bin
patching script interpreter paths in /nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5
checking for references to /build in /nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5...
/nix/store/agcvkgqnz979a024p7brjgrz8cgagsh0-mydumper-0.9.5
```
