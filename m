From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler 0.61: patch against CVE-2018-13988
Date: Sat, 01 Sep 2018 22:38:52 +0000
Message-ID: <45916.c417892193@nixpkgs.nixlore.dev>
In-Reply-To: <45916@nixpkgs.nixlore.dev>
References: <45916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45916#issuecomment-417892193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45916&attempt_id=482faf2f-73a2-4b0f-a195-36ea6fec4eb5)

Attempted: poppler_0_61

Partial log (click to expand)
```
shrinking /nix/store/pz74m7a6sbzam34725cmnjsk17z0c7i9-poppler-glib-0.61.0/lib/libpoppler.so.72.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pz74m7a6sbzam34725cmnjsk17z0c7i9-poppler-glib-0.61.0/lib
patching script interpreter paths in /nix/store/pz74m7a6sbzam34725cmnjsk17z0c7i9-poppler-glib-0.61.0
checking for references to /build in /nix/store/pz74m7a6sbzam34725cmnjsk17z0c7i9-poppler-glib-0.61.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/v8xm3yklq7fmc5cq469pqcsadv270k1x-poppler-glib-0.61.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8xm3yklq7fmc5cq469pqcsadv270k1x-poppler-glib-0.61.0-dev/lib
patching script interpreter paths in /nix/store/v8xm3yklq7fmc5cq469pqcsadv270k1x-poppler-glib-0.61.0-dev
checking for references to /build in /nix/store/v8xm3yklq7fmc5cq469pqcsadv270k1x-poppler-glib-0.61.0-dev...
```
