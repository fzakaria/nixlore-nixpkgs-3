From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Wed, 03 Oct 2018 18:10:17 +0000
Message-ID: <44077.c426739546@nixpkgs.nixlore.dev>
In-Reply-To: <44077@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#issuecomment-426739546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44077&attempt_id=adeb74c1-b95e-4617-8b7f-8a9e23168db8)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0
shrinking /nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0/lib  /nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0/bin
patching script interpreter paths in /nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0
/nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0...
/nix/store/dbxa9wbqdr0ckfzd0qh89kgv6pvw8fc5-slic3r-prusa-edition-1.41.0
```
