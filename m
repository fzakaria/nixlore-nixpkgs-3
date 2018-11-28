From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: multiple fixes
Date: Wed, 28 Nov 2018 14:30:44 +0000
Message-ID: <50720.c442466290@nixpkgs.nixlore.dev>
In-Reply-To: <50720@nixpkgs.nixlore.dev>
References: <50720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50720#issuecomment-442466290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50720&attempt_id=5a581ad5-026b-4aad-8c6f-06b82cb5a461)

Attempted: nlopt, slic3r-prusa3d

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1
shrinking /nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1/lib  /nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1/bin
patching script interpreter paths in /nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1
/nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1...
/nix/store/cvwwj8vlnjcvr90d0l6lpilk0j1fymrd-nlopt-2.5.0
/nix/store/crk9dz6nvl4bvflpax9nfy5k6rha9idi-slic3r-prusa-edition-1.41.1
```
