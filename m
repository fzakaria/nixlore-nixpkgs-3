From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.3 -> 1.11.0
Date: Thu, 14 Jun 2018 15:02:50 +0000
Message-ID: <41996.c397328069@nixpkgs.nixlore.dev>
In-Reply-To: <41996@nixpkgs.nixlore.dev>
References: <41996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41996#issuecomment-397328069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41996&attempt_id=815e95e5-0646-4d04-9c7d-f17ae412c7a2)

Attempted: libinput

Partial log (click to expand)
```
shrinking /nix/store/f4ndmw0l6qsny5wx0cfcfhw0sq9z1zaf-gobject-introspection-1.56.0-dev/bin/g-ir-compiler
gzipping man pages under /nix/store/f4ndmw0l6qsny5wx0cfcfhw0sq9z1zaf-gobject-introspection-1.56.0-dev/share/man/
strip is /nix/store/9izld2rdcq40lvlf6vjvyf2ps9vsn6bp-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f4ndmw0l6qsny5wx0cfcfhw0sq9z1zaf-gobject-introspection-1.56.0-dev/lib  /nix/store/f4ndmw0l6qsny5wx0cfcfhw0sq9z1zaf-gobject-introspection-1.56.0-dev/bin
patching script interpreter paths in /nix/store/f4ndmw0l6qsny5wx0cfcfhw0sq9z1zaf-gobject-introspection-1.56.0-dev
checking for references to /build in /nix/store/f4ndmw0l6qsny5wx0cfcfhw0sq9z1zaf-gobject-introspection-1.56.0-dev...
cannot build derivation '/nix/store/iq5qb002xk3x7d8yyd6n2b6qrmdjdgl8-libgudev-232.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zwvp4mda40mr5kq5p3gpm03lxqwpbrlh-libwacom-0.29.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bc36293nyk2ipmld6pc9p1w72p6av4dj-libinput-1.11.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/bc36293nyk2ipmld6pc9p1w72p6av4dj-libinput-1.11.0.drv' failed
```
