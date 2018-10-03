From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.6 -> 1.2.0
Date: Wed, 03 Oct 2018 09:30:26 +0000
Message-ID: <47720.c426570865@nixpkgs.nixlore.dev>
In-Reply-To: <47720@nixpkgs.nixlore.dev>
References: <47720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47720#issuecomment-426570865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47720&attempt_id=fcd0da29-bb09-4bfc-9fe9-90a022d31259)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0/bin/terraingenerator
shrinking /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0/bin/automappingconverter
gzipping man pages under /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0/lib  /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0/bin
patching script interpreter paths in /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0
checking for references to /build in /nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/hsib0ah3zlf677f5kgnr055pvwz3z103-tiled-1.2.0
```
