From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsh: 1.4.10 -> 1.4.13
Date: Sat, 29 Sep 2018 07:58:59 +0000
Message-ID: <47501.c425625554@nixpkgs.nixlore.dev>
In-Reply-To: <47501@nixpkgs.nixlore.dev>
References: <47501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47501#issuecomment-425625554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47501&attempt_id=779b3015-5140-401b-bd7b-a6a1e10bbb1f)

Attempted: browsh

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w5sky96i8f65dpdn5wcq2gd30dlmf7ak-browsh-1.4.13-bin
shrinking /nix/store/w5sky96i8f65dpdn5wcq2gd30dlmf7ak-browsh-1.4.13-bin/bin/browsh
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w5sky96i8f65dpdn5wcq2gd30dlmf7ak-browsh-1.4.13-bin/bin
patching script interpreter paths in /nix/store/w5sky96i8f65dpdn5wcq2gd30dlmf7ak-browsh-1.4.13-bin
checking for references to /build in /nix/store/w5sky96i8f65dpdn5wcq2gd30dlmf7ak-browsh-1.4.13-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/w5sky96i8f65dpdn5wcq2gd30dlmf7ak-browsh-1.4.13-bin
```
