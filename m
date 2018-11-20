From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Tue, 20 Nov 2018 22:00:32 +0000
Message-ID: <50527.c440444755@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-440444755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=e667a131-5a27-47e8-b16d-cd34d47b2724)

Attempted: cmark, at-spi2-atk

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2
shrinking /nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2/lib/gtk-2.0/modules/libatk-bridge.so
shrinking /nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2/lib/libatk-bridge-2.0.so.0.0.0
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2/lib
patching script interpreter paths in /nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2
checking for references to /build/ in /nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2...
/nix/store/gk48bwkkmj4i47vnp2jznpvq1ldcxy2c-cmark-0.28.3
/nix/store/0x4wyn65ybl7b0ll14lnww2023is8lkr-at-spi2-atk-2.26.2
```
