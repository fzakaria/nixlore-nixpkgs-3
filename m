From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.38.7 -> 1.39.1
Date: Sun, 18 Mar 2018 16:36:19 +0000
Message-ID: <37283.c374014042@nixpkgs.nixlore.dev>
In-Reply-To: <37283@nixpkgs.nixlore.dev>
References: <37283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37283#issuecomment-374014042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37283&attempt_id=b5aa8909-613c-427a-9acb-1a7f521bee20)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1
shrinking /nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1/lib  /nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1/bin
patching script interpreter paths in /nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1
/nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1...
/nix/store/a3h8d4n2mlzkjz1b25adx79ns1i8i98v-slic3r-prusa-edition-1.39.1
```
