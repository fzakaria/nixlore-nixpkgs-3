From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Thu, 29 Nov 2018 13:49:16 +0000
Message-ID: <51229.c442839694@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#issuecomment-442839694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51229&attempt_id=0b0ae8b3-c574-45df-9649-843ea6874748)

Attempted: python2.pkgs.fedpkg

The following builds were skipped because they don't evaluate on x86_64-linux: python3.pkgs.fedpkg

Partial log (click to expand)
```
/build/fedpkg-1.29
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29/lib  /nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29/bin
patching script interpreter paths in /nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29
checking for references to /build in /nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29...
wrapping `/nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29/bin/fedpkg'...
wrapping `/nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29/bin/fedpkg-stage'...
/nix/store/cyphpr9xrrzij259jb12s8as6bsi0h5r-python2.7-fedpkg-1.29
```
