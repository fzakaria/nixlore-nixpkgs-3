From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slic3r-prusa3d: use system version for eigen and glew
Date: Fri, 16 Feb 2018 21:55:58 +0000
Message-ID: <35058.c366369748@nixpkgs.nixlore.dev>
In-Reply-To: <35058@nixpkgs.nixlore.dev>
References: <35058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35058#issuecomment-366369748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35058&attempt_id=8138cb30-342b-4b4c-9fa7-99d812d0e138)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7
shrinking /nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7/lib  /nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7/bin
patching script interpreter paths in /nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7
/nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/fcb8ic4792clqckbb30xk0qa56gps6ya-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7...
/nix/store/1slgrqq5r1g0pmnai96x5w9021dya6wl-slic3r-prusa-edition-1.38.7
```
