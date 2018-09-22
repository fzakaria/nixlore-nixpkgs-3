From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.2.3 -> 5.2.4
Date: Sat, 22 Sep 2018 16:22:37 +0000
Message-ID: <47126.c423755599@nixpkgs.nixlore.dev>
In-Reply-To: <47126@nixpkgs.nixlore.dev>
References: <47126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47126#issuecomment-423755599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47126&attempt_id=59b99ab9-1d47-40f1-95b2-45a97f794079)

Attempted: awesome, vlc

The following builds were skipped because they don't evaluate on aarch64-linux: hydra

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2
shrinking /nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2/bin/.awesome-wrapped
gzipping man pages under /nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2/bin
patching script interpreter paths in /nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2
/nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2/bin/.awesome-client-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/sfs7x9lzbr0sibil6pgsihnvp4jvsnsy-awesome-4.2...
error: build of '/nix/store/z6jvsi0nrgcla2bhj21jkifp53wakr7a-vlc-3.0.3.drv' failed
```
