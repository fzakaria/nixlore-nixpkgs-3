From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: 0.29.0 -> 0.29.1
Date: Tue, 02 Oct 2018 22:01:57 +0000
Message-ID: <47689.c426445564@nixpkgs.nixlore.dev>
In-Reply-To: <47689@nixpkgs.nixlore.dev>
References: <47689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47689#issuecomment-426445564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47689&attempt_id=91e12e12-5f00-4713-91a0-73d2d26d41c2)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1
shrinking /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1/lib/libmpv.so.1.101.0
shrinking /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1/bin/.mpv-wrapped
gzipping man pages under /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1/lib  /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1/bin
patching script interpreter paths in /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1
checking for references to /build in /nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1...
/nix/store/nyp2c7rnr7zrg46y1jay56gchlcf0apw-mpv-0.29.1
```
