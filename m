From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtop: fix darwin build
Date: Mon, 11 Jun 2018 11:11:53 +0000
Message-ID: <41827.c396207548@nixpkgs.nixlore.dev>
In-Reply-To: <41827@nixpkgs.nixlore.dev>
References: <41827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41827#issuecomment-396207548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41827&attempt_id=4b9882c7-07a9-4f7f-8efb-13357b0c4191)

Attempted: libgtop

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Removing /nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0/share/gtk-doc
rmdir: failed to remove '/nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0
shrinking /nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0/lib/libgtop-2.0.so.11.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0/lib
patching script interpreter paths in /nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0
checking for references to /build in /nix/store/hagv8zv9fgr36vhq38y76h68dniks0gz-libgtop-2.38.0...
```
