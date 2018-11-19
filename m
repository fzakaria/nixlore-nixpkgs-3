From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: 10.31 -> 10.32
Date: Mon, 19 Nov 2018 02:42:02 +0000
Message-ID: <50661.c439755212@nixpkgs.nixlore.dev>
In-Reply-To: <50661@nixpkgs.nixlore.dev>
References: <50661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50661#issuecomment-439755212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50661&attempt_id=5d5fa718-c511-4c62-87bc-f9625b48b47e)

Attempted: pcre2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/3vjwkx9rl4fy6xmzpnqw3g1mrvgn3620-pcre2-10.32-man
checking for references to /build/ in /nix/store/3vjwkx9rl4fy6xmzpnqw3g1mrvgn3620-pcre2-10.32-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/k5pxfbcrl3wvls6gmxvhmi0kh0y1g043-pcre2-10.32-devdoc
gzipping man pages under /nix/store/k5pxfbcrl3wvls6gmxvhmi0kh0y1g043-pcre2-10.32-devdoc/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/k5pxfbcrl3wvls6gmxvhmi0kh0y1g043-pcre2-10.32-devdoc
checking for references to /build/ in /nix/store/k5pxfbcrl3wvls6gmxvhmi0kh0y1g043-pcre2-10.32-devdoc...
Moving /nix/store/gaandm57r5m8nxy25y2pnry07xgcq49d-pcre2-10.32-bin/bin/pcre2-config to /nix/store/gdgpbdnky9lds3j2p8zhdn8x7qy5chmv-pcre2-10.32-dev/bin/pcre2-config
rmdir: failed to remove '/nix/store/gaandm57r5m8nxy25y2pnry07xgcq49d-pcre2-10.32-bin/bin': Directory not empty
/nix/store/gaandm57r5m8nxy25y2pnry07xgcq49d-pcre2-10.32-bin
```
