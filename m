From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Sun, 11 Nov 2018 18:59:06 +0000
Message-ID: <50246.c437695198@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437695198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50246&attempt_id=e3b9b8c7-e9b3-4fa5-b461-b081d14c6429)

Attempted: libredirect

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ani97cssh4p7dniflksk889f4rvxdgis-libredirect-0
shrinking /nix/store/ani97cssh4p7dniflksk889f4rvxdgis-libredirect-0/lib/libredirect.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ani97cssh4p7dniflksk889f4rvxdgis-libredirect-0/lib
patching script interpreter paths in /nix/store/ani97cssh4p7dniflksk889f4rvxdgis-libredirect-0
checking for references to /build in /nix/store/ani97cssh4p7dniflksk889f4rvxdgis-libredirect-0...
/nix/store/ani97cssh4p7dniflksk889f4rvxdgis-libredirect-0
```
