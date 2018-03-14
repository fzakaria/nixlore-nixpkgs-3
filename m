From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editres: 1.0.6 -> 1.0.7
Date: Wed, 14 Mar 2018 09:38:53 +0000
Message-ID: <36973.c372959821@nixpkgs.nixlore.dev>
In-Reply-To: <36973@nixpkgs.nixlore.dev>
References: <36973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36973#issuecomment-372959821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36973&attempt_id=7fd38f5e-ad62-4d85-be00-23d8bad083de)

Attempted: editres

Partial log (click to expand)
```
make[2]: Leaving directory '/build/editres-1.0.7'
make[1]: Leaving directory '/build/editres-1.0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bcybrnizc2hv1h9y08avgw7c2glvh4lp-editres-1.0.7
shrinking /nix/store/bcybrnizc2hv1h9y08avgw7c2glvh4lp-editres-1.0.7/bin/editres
gzipping man pages under /nix/store/bcybrnizc2hv1h9y08avgw7c2glvh4lp-editres-1.0.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bcybrnizc2hv1h9y08avgw7c2glvh4lp-editres-1.0.7/bin
patching script interpreter paths in /nix/store/bcybrnizc2hv1h9y08avgw7c2glvh4lp-editres-1.0.7
checking for references to /build in /nix/store/bcybrnizc2hv1h9y08avgw7c2glvh4lp-editres-1.0.7...
```
