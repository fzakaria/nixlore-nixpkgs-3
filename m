From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r-prusa3d: 1.38.7 -> 1.39.1
Date: Sun, 18 Mar 2018 19:00:47 +0000
Message-ID: <37283.c374033754@nixpkgs.nixlore.dev>
In-Reply-To: <37283@nixpkgs.nixlore.dev>
References: <37283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37283#issuecomment-374033754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37283&attempt_id=c24b0e5e-c940-4152-b34a-0a8405e133a3)

Attempted: slic3r-prusa3d

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1
shrinking /nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1/lib/slic3r-prusa3d/auto/Slic3r/XS/XS.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1/lib  /nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1/bin
patching script interpreter paths in /nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1
/nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1/bin/.slic3r-prusa3d-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1...
/nix/store/4iys40kj5sn57ygalqs8xiks42x6pk7a-slic3r-prusa-edition-1.39.1
```
