From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl-fts: setup-hook to add -lfts, use in xar and libselinux
Date: Mon, 26 Mar 2018 19:16:41 +0000
Message-ID: <37885.c376280157@nixpkgs.nixlore.dev>
In-Reply-To: <37885@nixpkgs.nixlore.dev>
References: <37885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37885#issuecomment-376280157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37885&attempt_id=65857718-fb5f-4f54-adc6-3a4c13c3c7da)

Attempted: libselinux, musl-fts, xar

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ixhrn6l83imws0lp5d7svapzbi1ni7wa-musl-fts-2017-01-13
shrinking /nix/store/ixhrn6l83imws0lp5d7svapzbi1ni7wa-musl-fts-2017-01-13/lib/libfts.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixhrn6l83imws0lp5d7svapzbi1ni7wa-musl-fts-2017-01-13/lib
patching script interpreter paths in /nix/store/ixhrn6l83imws0lp5d7svapzbi1ni7wa-musl-fts-2017-01-13
checking for references to /build in /nix/store/ixhrn6l83imws0lp5d7svapzbi1ni7wa-musl-fts-2017-01-13...
/nix/store/h69csf8khs9k6pfb2qspcgazx0rxsh68-libselinux-2.4
/nix/store/ixhrn6l83imws0lp5d7svapzbi1ni7wa-musl-fts-2017-01-13
/nix/store/xh9jm8221abk44l365g518446y6hicvl-xar-1.6.1
```
