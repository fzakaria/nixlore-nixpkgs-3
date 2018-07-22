From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: 1.6.62 -> 1.6.63
Date: Sun, 22 Jul 2018 06:54:08 +0000
Message-ID: <43921.c406845536@nixpkgs.nixlore.dev>
In-Reply-To: <43921@nixpkgs.nixlore.dev>
References: <43921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43921#issuecomment-406845536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43921&attempt_id=1da41cd8-c22b-48aa-b1de-9dd8fafb9546)

Attempted: blender

Partial log (click to expand)
```
-- Installing: /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b/bin/blenderplayer
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b
shrinking /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b/bin/blender
shrinking /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b/bin/blenderplayer
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b/bin
patching script interpreter paths in /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b
/nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b/bin/blender-thumbnailer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/ig4xp8nfqga0x14k7mmqiwc35zp7w3cn-python3-3.5.5/bin/python3"
checking for references to /build in /nix/store/fk428pqp44wdm2cpvqq0lyx6ry0vna0g-blender-2.79b...
```
