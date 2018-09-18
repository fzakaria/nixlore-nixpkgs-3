From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aesop: fix build with vala_42
Date: Tue, 18 Sep 2018 18:15:13 +0000
Message-ID: <46848.c422494835@nixpkgs.nixlore.dev>
In-Reply-To: <46848@nixpkgs.nixlore.dev>
References: <46848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46848#issuecomment-422494835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46848&attempt_id=cff23e2c-6b12-47b9-b838-694006ec5c17)

Attempted: aesop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5/bin/com.github.lainsce.aesop
shrinking RPATHs of ELF executables and libraries in /nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5
shrinking /nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5/bin/.com.github.lainsce.aesop-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5/bin
patching script interpreter paths in /nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5
checking for references to /build in /nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5...
/nix/store/7a93alaymx0ry0b3mxh8v7f5vfh4mr5c-aesop-1.0.5
```
