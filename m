From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.3.3 -> 0.3.4
Date: Wed, 07 Nov 2018 12:08:38 +0000
Message-ID: <49823.c436602786@nixpkgs.nixlore.dev>
In-Reply-To: <49823@nixpkgs.nixlore.dev>
References: <49823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49823#issuecomment-436602786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49823&attempt_id=4d7145eb-1d54-417a-b34a-eecae7d6f041)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rimndnzysdza9iixiaz1fqnx2yfz6f5s-zathura-djvu-0.2.8
shrinking /nix/store/rimndnzysdza9iixiaz1fqnx2yfz6f5s-zathura-djvu-0.2.8/lib/zathura/libdjvu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rimndnzysdza9iixiaz1fqnx2yfz6f5s-zathura-djvu-0.2.8/lib
patching script interpreter paths in /nix/store/rimndnzysdza9iixiaz1fqnx2yfz6f5s-zathura-djvu-0.2.8
checking for references to /build in /nix/store/rimndnzysdza9iixiaz1fqnx2yfz6f5s-zathura-djvu-0.2.8...
building '/nix/store/v69y5j3skica2lha7s4cskp1pcwblqpa-zathura-with-plugins-0.4.1.drv'...
/nix/store/mwayydr8rg3a2lc4fdr22p6zlq0v1d6i-zathura-with-plugins-0.4.1
```
