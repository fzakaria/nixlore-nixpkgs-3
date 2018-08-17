From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.7.0 -> 2.7.1
Date: Fri, 17 Aug 2018 07:41:53 +0000
Message-ID: <45205.c413784914@nixpkgs.nixlore.dev>
In-Reply-To: <45205@nixpkgs.nixlore.dev>
References: <45205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45205#issuecomment-413784914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45205&attempt_id=93ae8e95-5ce1-4b9c-8632-f2dc8c94ca48)

Attempted: krusader

Partial log (click to expand)
```
shrinking /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1/bin/.krusader-wrapped
shrinking /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1/lib/qt-5.11/plugins/kio_krarc.so
shrinking /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1/lib/qt-5.11/plugins/kio_iso.so
gzipping man pages under /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1/lib  /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1/bin
patching script interpreter paths in /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1
checking for references to /build in /nix/store/a3vn8w4a2m1b6cfpi95sajb8a1sigc8h-krusader-2.7.1...
postPatchMkspecs
postPatchMkspecs
```
