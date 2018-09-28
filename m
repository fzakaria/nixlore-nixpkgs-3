From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsh: 1.4.10 -> 1.4.13
Date: Fri, 28 Sep 2018 22:46:56 +0000
Message-ID: <47501.c425586883@nixpkgs.nixlore.dev>
In-Reply-To: <47501@nixpkgs.nixlore.dev>
References: <47501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47501#issuecomment-425586883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47501&attempt_id=13d1b636-9ec0-439f-8ed5-d876306855a1)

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
