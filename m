From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.3 -> 1.8.0
Date: Thu, 20 Sep 2018 07:27:07 +0000
Message-ID: <46938.c423071028@nixpkgs.nixlore.dev>
In-Reply-To: <46938@nixpkgs.nixlore.dev>
References: <46938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46938#issuecomment-423071028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46938&attempt_id=b4e9de8d-3d0c-4c63-b33c-afd7e186aa4a)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkgl202sw6mgznr1dmxxw2yl7dxw640s-unbound-1.8.0-lib/lib
patching script interpreter paths in /nix/store/nkgl202sw6mgznr1dmxxw2yl7dxw640s-unbound-1.8.0-lib
checking for references to /build in /nix/store/nkgl202sw6mgznr1dmxxw2yl7dxw640s-unbound-1.8.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/q89wj5vbblglw9hydf9ajnw8yahicii1-unbound-1.8.0-man
gzipping man pages under /nix/store/q89wj5vbblglw9hydf9ajnw8yahicii1-unbound-1.8.0-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q89wj5vbblglw9hydf9ajnw8yahicii1-unbound-1.8.0-man
checking for references to /build in /nix/store/q89wj5vbblglw9hydf9ajnw8yahicii1-unbound-1.8.0-man...
/nix/store/vbsq9camlyc6809r3dsk2w7sz2v9jiim-unbound-1.8.0
```
