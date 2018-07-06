From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.40.0 -> 1.40.1
Date: Fri, 06 Jul 2018 09:27:43 +0000
Message-ID: <43102.c402980991@nixpkgs.nixlore.dev>
In-Reply-To: <43102@nixpkgs.nixlore.dev>
References: <43102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43102#issuecomment-402980991
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43102&attempt_id=ea930fea-397b-41d0-b9e9-cff1afe7a92e)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1
shrinking /nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1/lib  /nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1/bin
patching script interpreter paths in /nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1
/nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1...
/nix/store/pi9f00nl6vfjvwz9hnfrki36q1r5k596-slic3r-prusa-edition-1.40.1
```
