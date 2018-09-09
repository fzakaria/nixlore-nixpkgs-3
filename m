From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.5 -> 13.0.6
Date: Sun, 09 Sep 2018 11:32:34 +0000
Message-ID: <46236.c419709553@nixpkgs.nixlore.dev>
In-Reply-To: <46236@nixpkgs.nixlore.dev>
References: <46236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46236#issuecomment-419709553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46236&attempt_id=25d8121c-cd98-4a53-bd70-bd2356ca98a3)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4z3cddjx3nl681wdcw8d9d4av8q3i64w-nextcloud-13.0.6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4z3cddjx3nl681wdcw8d9d4av8q3i64w-nextcloud-13.0.6/lib
patching script interpreter paths in /nix/store/4z3cddjx3nl681wdcw8d9d4av8q3i64w-nextcloud-13.0.6
checking for references to /build in /nix/store/4z3cddjx3nl681wdcw8d9d4av8q3i64w-nextcloud-13.0.6...
/nix/store/4z3cddjx3nl681wdcw8d9d4av8q3i64w-nextcloud-13.0.6
```
