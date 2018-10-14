From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libowfat: 0.31 -> 0.32
Date: Sun, 14 Oct 2018 14:59:21 +0000
Message-ID: <48414.c429633215@nixpkgs.nixlore.dev>
In-Reply-To: <48414@nixpkgs.nixlore.dev>
References: <48414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48414#issuecomment-429633215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48414&attempt_id=d4847430-8655-4d3b-890a-78e2af519ab3)

Attempted: libowfat

Partial log (click to expand)
```
install -m 644 libowfat.a /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32/lib
post-installation fixup
moving /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32/man to /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32
gzipping man pages under /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32/lib
patching script interpreter paths in /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32
checking for references to /build in /nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32...
/nix/store/w1p0kxr7qd12palk3f31634f4i9v4ppk-libowfat-0.32
```
