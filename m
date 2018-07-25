From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 01:44:44 +0000
Message-ID: <44069.c407605892@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407605892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44069&attempt_id=d7239130-f841-4592-bb3c-ac1c1711f170)

Attempted: libgcc, libstdcxx5

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/rg3g1w2hn7kw1cnvmnsc7ya4bwxwgw0j-libgcc-7.3.0-dev
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rg3g1w2hn7kw1cnvmnsc7ya4bwxwgw0j-libgcc-7.3.0-dev/lib
patching script interpreter paths in /nix/store/rg3g1w2hn7kw1cnvmnsc7ya4bwxwgw0j-libgcc-7.3.0-dev
checking for references to /build in /nix/store/rg3g1w2hn7kw1cnvmnsc7ya4bwxwgw0j-libgcc-7.3.0-dev...
error: build of '/nix/store/wjf058s0ghn1k25h9f94lkyy16ma1457-libstdc++5-3.3.6.drv' failed
```
