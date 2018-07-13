From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.11 -> 2.4.13
Date: Fri, 13 Jul 2018 10:03:21 +0000
Message-ID: <43471.c404788209@nixpkgs.nixlore.dev>
In-Reply-To: <43471@nixpkgs.nixlore.dev>
References: <43471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43471#issuecomment-404788209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43471&attempt_id=9ab0bbdc-1347-49c5-bbb6-cd7603e09529)

Attempted: igv

Partial log (click to expand)
```
'log4j-core-2.11.0.jar' -> '/nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13/share/log4j-core-2.11.0.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13/bin
patching script interpreter paths in /nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13
/nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13...
/nix/store/xd5c6mib8a2qrfskmhrz7nn62zf763kr-igv-2.4.13
```
