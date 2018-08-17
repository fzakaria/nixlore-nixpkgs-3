From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Fri, 17 Aug 2018 10:57:52 +0000
Message-ID: <45235.c413830697@nixpkgs.nixlore.dev>
In-Reply-To: <45235@nixpkgs.nixlore.dev>
References: <45235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45235#issuecomment-413830697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45235&attempt_id=00f868eb-293b-4275-aff7-1e261d21b652)

Attempted: gdb

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-gdb-8.1.1.drv-0/gdb-8.1.1/gdb'
make[2]: Leaving directory '/private/tmp/nix-build-gdb-8.1.1.drv-0/gdb-8.1.1/gdb'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-gdb-8.1.1.drv-0/gdb-8.1.1'
removed '/nix/store/18sn36awml907glqcp28ax7rfgzb4d6g-gdb-8.1.1/share/info/bfd.info'
post-installation fixup
gzipping man pages under /nix/store/18sn36awml907glqcp28ax7rfgzb4d6g-gdb-8.1.1/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/18sn36awml907glqcp28ax7rfgzb4d6g-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/18sn36awml907glqcp28ax7rfgzb4d6g-gdb-8.1.1
```
