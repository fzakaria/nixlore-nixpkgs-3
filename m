From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.11 -> 2.1.12
Date: Mon, 26 Mar 2018 05:56:14 +0000
Message-ID: <37845.c376054531@nixpkgs.nixlore.dev>
In-Reply-To: <37845@nixpkgs.nixlore.dev>
References: <37845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37845#issuecomment-376054531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37845&attempt_id=2e7a3562-3edb-4a86-9772-0490afd4fa7f)

Attempted: talloc

Partial log (click to expand)
```
* installing pytalloc.h as /nix/store/a10n91x16cja4n9kqp9186gs3b3g9g4q-talloc-2.1.12/include/pytalloc.h
Waf: Leaving directory `/private/tmp/nix-build-talloc-2.1.12.drv-0/talloc-2.1.12/bin'
'install' finished successfully (0.616s)
ar: creating archive /nix/store/a10n91x16cja4n9kqp9186gs3b3g9g4q-talloc-2.1.12/lib/libtalloc.a
post-installation fixup
gzipping man pages under /nix/store/a10n91x16cja4n9kqp9186gs3b3g9g4q-talloc-2.1.12/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a10n91x16cja4n9kqp9186gs3b3g9g4q-talloc-2.1.12/lib
patching script interpreter paths in /nix/store/a10n91x16cja4n9kqp9186gs3b3g9g4q-talloc-2.1.12
/nix/store/a10n91x16cja4n9kqp9186gs3b3g9g4q-talloc-2.1.12
```
