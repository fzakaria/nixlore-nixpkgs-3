From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: 2.0.2 -> 2.0.4
Date: Thu, 08 Nov 2018 21:57:31 +0000
Message-ID: <49948.c437170724@nixpkgs.nixlore.dev>
In-Reply-To: <49948@nixpkgs.nixlore.dev>
References: <49948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49948#issuecomment-437170724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49948&attempt_id=357a01bb-572d-422d-bd93-97b1a6cadfc9)

Attempted: SDL2_mixer

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b134h4hcank006yka58i62j8ll4hi5kc-SDL2_mixer-2.0.4
shrinking /nix/store/b134h4hcank006yka58i62j8ll4hi5kc-SDL2_mixer-2.0.4/lib/libSDL2_mixer-2.0.so.0.2.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b134h4hcank006yka58i62j8ll4hi5kc-SDL2_mixer-2.0.4/lib
patching script interpreter paths in /nix/store/b134h4hcank006yka58i62j8ll4hi5kc-SDL2_mixer-2.0.4
checking for references to /build in /nix/store/b134h4hcank006yka58i62j8ll4hi5kc-SDL2_mixer-2.0.4...
/nix/store/b134h4hcank006yka58i62j8ll4hi5kc-SDL2_mixer-2.0.4
```
