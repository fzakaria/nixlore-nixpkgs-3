From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxel: 0.8.0 -> 0.8.1
Date: Wed, 03 Oct 2018 18:32:18 +0000
Message-ID: <47789.c426747325@nixpkgs.nixlore.dev>
In-Reply-To: <47789@nixpkgs.nixlore.dev>
References: <47789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47789#issuecomment-426747325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47789&attempt_id=a35e2023-c81e-4323-9954-5b4331e3be29)

Attempted: goxel

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1/bin/goxel
shrinking RPATHs of ELF executables and libraries in /nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1
shrinking /nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1/bin/.goxel-wrapped
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1/bin
patching script interpreter paths in /nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1
checking for references to /build in /nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1...
/nix/store/53sbx6n12h79hzy3ivf32bdzk0ipdcac-goxel-0.8.1
```
