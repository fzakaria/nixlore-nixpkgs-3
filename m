From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 01:24:20 +0000
Message-ID: <50527.c439660175@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439660175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=eecef1b2-2532-4c32-bae5-a99c15be1412)

Attempted: glib, ninja

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hlvhnbprimqq6rlzr9s4ylpq8ikbybsq-ninja-1.8.2
shrinking /nix/store/hlvhnbprimqq6rlzr9s4ylpq8ikbybsq-ninja-1.8.2/bin/ninja
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hlvhnbprimqq6rlzr9s4ylpq8ikbybsq-ninja-1.8.2/bin
patching script interpreter paths in /nix/store/hlvhnbprimqq6rlzr9s4ylpq8ikbybsq-ninja-1.8.2
checking for references to /build/ in /nix/store/hlvhnbprimqq6rlzr9s4ylpq8ikbybsq-ninja-1.8.2...
/nix/store/jglaxw6aghh4rplmv3xxhslhdr3vmmzi-glib-2.56.0-bin
/nix/store/hlvhnbprimqq6rlzr9s4ylpq8ikbybsq-ninja-1.8.2
```
