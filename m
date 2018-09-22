From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: init at 0.3.0
Date: Sat, 22 Sep 2018 23:11:01 +0000
Message-ID: <47195.c423779803@nixpkgs.nixlore.dev>
In-Reply-To: <47195@nixpkgs.nixlore.dev>
References: <47195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47195#issuecomment-423779803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47195&attempt_id=193d0394-0013-4dcb-85d3-96627582df5d)

Attempted: desync

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xq4mdkjafxnp382xcm3sqrp02mcxkj0k-desync-0.3.0-bin
shrinking /nix/store/xq4mdkjafxnp382xcm3sqrp02mcxkj0k-desync-0.3.0-bin/bin/desync
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xq4mdkjafxnp382xcm3sqrp02mcxkj0k-desync-0.3.0-bin/bin
patching script interpreter paths in /nix/store/xq4mdkjafxnp382xcm3sqrp02mcxkj0k-desync-0.3.0-bin
checking for references to /build in /nix/store/xq4mdkjafxnp382xcm3sqrp02mcxkj0k-desync-0.3.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/xq4mdkjafxnp382xcm3sqrp02mcxkj0k-desync-0.3.0-bin
```
