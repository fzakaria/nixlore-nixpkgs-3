From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: don't build with dblatex by default
Date: Mon, 17 Sep 2018 02:06:59 +0000
Message-ID: <46761.c421873493@nixpkgs.nixlore.dev>
In-Reply-To: <46761@nixpkgs.nixlore.dev>
References: <46761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46761#issuecomment-421873493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46761&attempt_id=3f87e2ad-e32f-4923-a02e-1ef8e04992bf)

Attempted: gtk-doc

Partial log (click to expand)
```
 /nix/store/y6xix9v9pqpvq01va129fqyhh32aiiwq-coreutils-8.29/bin/mkdir -p '/nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28/share/gtk-doc/python/gtkdoc'
 /nix/store/y6xix9v9pqpvq01va129fqyhh32aiiwq-coreutils-8.29/bin/install -c -m 644 gtkdoc/__init__.py gtkdoc/check.py gtkdoc/common.py gtkdoc/config.py gtkdoc/fixxref.py gtkdoc/md_to_db.py gtkdoc/mkdb.py gtkdoc/mkhtml.py gtkdoc/mkhtml2.py gtkdoc/mkman.py gtkdoc/mkpdf.py gtkdoc/rebase.py gtkdoc/scan.py gtkdoc/scangobj.py '/nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28/share/gtk-doc/python/gtkdoc'
make[2]: Leaving directory '/build/gtk-doc-1.28'
make[1]: Leaving directory '/build/gtk-doc-1.28'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28
strip is /nix/store/v372zgd5rpwkw9d7r8f1s8063c08chw1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28/lib  /nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28/bin
patching script interpreter paths in /nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28
checking for references to /build in /nix/store/i7jh5xkzi39y2hbb63gxjdrm83hwxdgp-gtk-doc-1.28...
```
