From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: backport 0.27-rc1 to 18.09
Date: Sat, 17 Nov 2018 13:59:25 +0000
Message-ID: <50497.c439619022@nixpkgs.nixlore.dev>
In-Reply-To: <50497@nixpkgs.nixlore.dev>
References: <50497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50497#issuecomment-439619022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50497&attempt_id=10ebcc54-6ff1-4ebb-a61b-1b8ab8e945a2)

Attempted: exiv2

Partial log (click to expand)
```
-- Installing: /nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1/bin/geotag
-- Installing: /nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1/share/man/man1/exiv2samples.1
post-installation fixup
gzipping man pages under /nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1/lib  /nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1/bin
patching script interpreter paths in /nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gccly4z41p1pcb05hbv4vkbyh00i4m19-exiv2-0.27-rc1-dev
/nix/store/bwgv7gwwzlxwkjyvd73p9cd58ij94fxi-exiv2-0.27-rc1
```
