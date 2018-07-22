From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180610 -> 20180716
Date: Sun, 22 Jul 2018 02:54:05 +0000
Message-ID: <43945.c406837289@nixpkgs.nixlore.dev>
In-Reply-To: <43945@nixpkgs.nixlore.dev>
References: <43945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43945#issuecomment-406837289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43945&attempt_id=e8f5de1e-9c36-4b48-a149-67e8d2354e56)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nxy2hjrvjs6y2gr2hsclczw5jxdipxa-closure-compiler-20180716
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nxy2hjrvjs6y2gr2hsclczw5jxdipxa-closure-compiler-20180716/bin
patching script interpreter paths in /nix/store/9nxy2hjrvjs6y2gr2hsclczw5jxdipxa-closure-compiler-20180716
checking for references to /build in /nix/store/9nxy2hjrvjs6y2gr2hsclczw5jxdipxa-closure-compiler-20180716...
/nix/store/9nxy2hjrvjs6y2gr2hsclczw5jxdipxa-closure-compiler-20180716
```
