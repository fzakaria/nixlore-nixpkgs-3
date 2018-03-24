From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glyr: enable darwin build
Date: Sat, 24 Mar 2018 19:12:00 +0000
Message-ID: <37738.c375917463@nixpkgs.nixlore.dev>
In-Reply-To: <37738@nixpkgs.nixlore.dev>
References: <37738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37738#issuecomment-375917463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37738&attempt_id=9bcf95a5-12fe-43df-952a-59291cb63b33)

Attempted: glyr

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10
shrinking /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10/bin/glyrc
shrinking /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10/lib/libglyr.so.1.1.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10/lib  /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10/bin
patching script interpreter paths in /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10
checking for references to /build in /nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10...
/nix/store/c12sc1zg2l6pymwkf9af152xf5siplyz-glyr-1.0.10
```
