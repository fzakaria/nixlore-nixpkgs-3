From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: don't build with dblatex by default
Date: Mon, 17 Sep 2018 00:14:14 +0000
Message-ID: <46761.c421857932@nixpkgs.nixlore.dev>
In-Reply-To: <46761@nixpkgs.nixlore.dev>
References: <46761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46761#issuecomment-421857932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46761&attempt_id=58e07993-9c7d-4725-834b-502e7146ee86)

Attempted: gtk-doc

Partial log (click to expand)
```
 /nix/store/v72a581ms1xzgv3s44s8k2dyhb6d5fjl-coreutils-8.29/bin/mkdir -p '/nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28/share/gtk-doc/python/gtkdoc'
 /nix/store/v72a581ms1xzgv3s44s8k2dyhb6d5fjl-coreutils-8.29/bin/install -c -m 644 gtkdoc/__init__.py gtkdoc/check.py gtkdoc/common.py gtkdoc/config.py gtkdoc/fixxref.py gtkdoc/md_to_db.py gtkdoc/mkdb.py gtkdoc/mkhtml.py gtkdoc/mkhtml2.py gtkdoc/mkman.py gtkdoc/mkpdf.py gtkdoc/rebase.py gtkdoc/scan.py gtkdoc/scangobj.py '/nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28/share/gtk-doc/python/gtkdoc'
make[2]: Leaving directory '/build/gtk-doc-1.28'
make[1]: Leaving directory '/build/gtk-doc-1.28'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28
strip is /nix/store/1ji4bvprnyx38ym1d0zcgl2bpw5zrh2d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28/lib  /nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28/bin
patching script interpreter paths in /nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28
checking for references to /build in /nix/store/a0wwwvkfblhl7b7kr05l3pnnglzss89n-gtk-doc-1.28...
```
