From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.7 -> 2.6.8
Date: Fri, 07 Sep 2018 00:45:20 +0000
Message-ID: <46247.c419285335@nixpkgs.nixlore.dev>
In-Reply-To: <46247@nixpkgs.nixlore.dev>
References: <46247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46247#issuecomment-419285335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46247&attempt_id=2e17639c-b244-48b6-9406-58f8eb272f77)

Attempted: lynis

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7gy1bnw26psx00n6l8v2mm5ca4czls9k-lynis-2.6.8
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7gy1bnw26psx00n6l8v2mm5ca4czls9k-lynis-2.6.8/bin
patching script interpreter paths in /nix/store/7gy1bnw26psx00n6l8v2mm5ca4czls9k-lynis-2.6.8
/nix/store/7gy1bnw26psx00n6l8v2mm5ca4czls9k-lynis-2.6.8/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7gy1bnw26psx00n6l8v2mm5ca4czls9k-lynis-2.6.8...
/nix/store/7gy1bnw26psx00n6l8v2mm5ca4czls9k-lynis-2.6.8
```
