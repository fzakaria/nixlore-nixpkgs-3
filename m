From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.39.1 -> 1.39.2
Date: Thu, 10 May 2018 09:16:45 +0000
Message-ID: <40263.c388000316@nixpkgs.nixlore.dev>
In-Reply-To: <40263@nixpkgs.nixlore.dev>
References: <40263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40263#issuecomment-388000316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40263&attempt_id=6aa567a5-364f-430d-acb4-e42a2aaf17a5)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2
shrinking /nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2/lib  /nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2/bin
patching script interpreter paths in /nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2
/nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2...
/nix/store/hs2psczxwwxczczdfc9f1rcfkm176r1g-slic3r-prusa-edition-1.39.2
```
