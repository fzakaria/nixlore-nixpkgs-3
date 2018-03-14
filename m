From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atk: 2.26.1 -> 2.28.1
Date: Wed, 14 Mar 2018 06:44:03 +0000
Message-ID: <36960.c372920698@nixpkgs.nixlore.dev>
In-Reply-To: <36960@nixpkgs.nixlore.dev>
References: <36960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36960#issuecomment-372920698
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36960&attempt_id=a773ed32-1008-49cb-8ceb-9d81d3d9372d)

Attempted: atk

Partial log (click to expand)
```
shrinking /nix/store/gqr774xsr2qkb7g7s5zz56lyvdf0qm0c-atk-2.28.1/lib/libatk-1.0.so.0.22810.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gqr774xsr2qkb7g7s5zz56lyvdf0qm0c-atk-2.28.1/lib 
patching script interpreter paths in /nix/store/gqr774xsr2qkb7g7s5zz56lyvdf0qm0c-atk-2.28.1
checking for references to /tmp/nix-build-atk-2.28.1.drv-0 in /nix/store/gqr774xsr2qkb7g7s5zz56lyvdf0qm0c-atk-2.28.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/dnj38s93g22v16il20k9jgm7x7lifq32-atk-2.28.1-dev
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dnj38s93g22v16il20k9jgm7x7lifq32-atk-2.28.1-dev/lib 
patching script interpreter paths in /nix/store/dnj38s93g22v16il20k9jgm7x7lifq32-atk-2.28.1-dev
checking for references to /tmp/nix-build-atk-2.28.1.drv-0 in /nix/store/dnj38s93g22v16il20k9jgm7x7lifq32-atk-2.28.1-dev...
```
