From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_libical:_2.0.0_=E2=86=92_3.0.3?=
Date: Fri, 29 Jun 2018 14:22:15 +0000
Message-ID: <42762.c401369391@nixpkgs.nixlore.dev>
In-Reply-To: <42762@nixpkgs.nixlore.dev>
References: <42762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42762#issuecomment-401369391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42762&attempt_id=6b5cbb9d-fb11-4fbc-ba12-3f291e477e2f)

Attempted: libical

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.california

Partial log (click to expand)
```
 /nix/store/2q3ksv7l2al20jbkdi2zz1qnynwj9aff-coreutils-8.29/bin/install -c -m 644 gtkdoc/__init__.py gtkdoc/check.py gtkdoc/common.py gtkdoc/config.py gtkdoc/fixxref.py gtkdoc/md_to_db.py gtkdoc/mkdb.py gtkdoc/mkhtml.py gtkdoc/mkhtml2.py gtkdoc/mkman.py gtkdoc/mkpdf.py gtkdoc/rebase.py gtkdoc/scan.py gtkdoc/scangobj.py '/nix/store/k85iqingx8nx2zladyg5p0g31fbpkmay-gtk-doc-1.28/share/gtk-doc/python/gtkdoc'
make[2]: Leaving directory '/private/tmp/nix-build-gtk-doc-1.28.drv-0/gtk-doc-1.28'
make[1]: Leaving directory '/private/tmp/nix-build-gtk-doc-1.28.drv-0/gtk-doc-1.28'
post-installation fixup
strip is /nix/store/vq8pdc5zyjqzjscbqhl00raz2p2h86pm-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k85iqingx8nx2zladyg5p0g31fbpkmay-gtk-doc-1.28/lib  /nix/store/k85iqingx8nx2zladyg5p0g31fbpkmay-gtk-doc-1.28/bin
patching script interpreter paths in /nix/store/k85iqingx8nx2zladyg5p0g31fbpkmay-gtk-doc-1.28
/nix/store/k85iqingx8nx2zladyg5p0g31fbpkmay-gtk-doc-1.28/bin/gtkdocize: interpreter directive changed from "/bin/sh" to "/nix/store/7gn73pvcmk43mzrfri6f5rg8a6p4wgl4-bash-4.4-p23/bin/sh"
cannot build derivation '/nix/store/ha0005fx18yck4vwgl63xq4dcsxkbxw5-libical-3.0.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ha0005fx18yck4vwgl63xq4dcsxkbxw5-libical-3.0.3.drv' failed
```
