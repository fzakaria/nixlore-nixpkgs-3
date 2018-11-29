From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.41.1 -> 1.41.2
Date: Thu, 29 Nov 2018 05:18:42 +0000
Message-ID: <51209.c442709794@nixpkgs.nixlore.dev>
In-Reply-To: <51209@nixpkgs.nixlore.dev>
References: <51209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51209#issuecomment-442709794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51209&attempt_id=93c882df-9e9d-4ae8-be80-7ae98fed777c)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2
shrinking /nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2/lib  /nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2/bin
patching script interpreter paths in /nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2
/nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2...
/nix/store/3z0b19i6dvzbhh4prprg7fj6g275mv6s-slic3r-prusa-edition-1.41.2
```
