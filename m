From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-scan: 3.26.3 -> 3.28.0
Date: Thu, 15 Mar 2018 14:45:44 +0000
Message-ID: <37113.c373400952@nixpkgs.nixlore.dev>
In-Reply-To: <37113@nixpkgs.nixlore.dev>
References: <37113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37113#issuecomment-373400952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37113&attempt_id=ec14ba8e-62fe-47a6-b105-1001057b8132)

Attempted: simple-scan

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0/bin/simple-scan
shrinking RPATHs of ELF executables and libraries in /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0
shrinking /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0/bin/.simple-scan-wrapped
gzipping man pages under /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0/bin
patching script interpreter paths in /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0
checking for references to /build in /nix/store/i1f5qgqy0q8zj0mcfpck6hy97k3af097-simple-scan-3.28.0...
```
