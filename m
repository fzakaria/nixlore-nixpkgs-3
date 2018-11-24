From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixman: 0.34.0 -> 0.36.0
Date: Sat, 24 Nov 2018 00:37:40 +0000
Message-ID: <50971.c441333158@nixpkgs.nixlore.dev>
In-Reply-To: <50971@nixpkgs.nixlore.dev>
References: <50971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50971#issuecomment-441333158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50971&attempt_id=5a011d57-012a-4f69-a904-e051dfcdf5cd)

Attempted: pixman

Partial log (click to expand)
```
make[2]: Leaving directory '/build/pixman-0.36.0'
make[1]: Leaving directory '/build/pixman-0.36.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yilwsh9xpv822fpphr04pwbp2dn9rb25-pixman-0.36.0
shrinking /nix/store/yilwsh9xpv822fpphr04pwbp2dn9rb25-pixman-0.36.0/lib/libpixman-1.so.0.36.0
strip is /nix/store/yyx28sl7a9n4xs9f82v0llpvrmryanan-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yilwsh9xpv822fpphr04pwbp2dn9rb25-pixman-0.36.0/lib
patching script interpreter paths in /nix/store/yilwsh9xpv822fpphr04pwbp2dn9rb25-pixman-0.36.0
checking for references to /build/ in /nix/store/yilwsh9xpv822fpphr04pwbp2dn9rb25-pixman-0.36.0...
/nix/store/yilwsh9xpv822fpphr04pwbp2dn9rb25-pixman-0.36.0
```
