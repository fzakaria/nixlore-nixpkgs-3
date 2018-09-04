From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-menu: init at 3.3.10
Date: Tue, 04 Sep 2018 01:50:02 +0000
Message-ID: <46022.c418217945@nixpkgs.nixlore.dev>
In-Reply-To: <46022@nixpkgs.nixlore.dev>
References: <46022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46022#issuecomment-418217945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46022&attempt_id=bcbe9fd5-384b-4a7d-89d8-ea10dd328a81)

Attempted: deepin.deepin-menu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1p0dj6ixwypf5g5x1vq5sacxl303gqyy-deepin-menu-3.3.10
shrinking /nix/store/1p0dj6ixwypf5g5x1vq5sacxl303gqyy-deepin-menu-3.3.10/bin/deepin-menu
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1p0dj6ixwypf5g5x1vq5sacxl303gqyy-deepin-menu-3.3.10/bin
patching script interpreter paths in /nix/store/1p0dj6ixwypf5g5x1vq5sacxl303gqyy-deepin-menu-3.3.10
checking for references to /build in /nix/store/1p0dj6ixwypf5g5x1vq5sacxl303gqyy-deepin-menu-3.3.10...
postPatchMkspecs
/nix/store/1p0dj6ixwypf5g5x1vq5sacxl303gqyy-deepin-menu-3.3.10
```
