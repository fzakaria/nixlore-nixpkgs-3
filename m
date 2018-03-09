From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.25 -> 1.27
Date: Fri, 09 Mar 2018 01:00:23 +0000
Message-ID: <36588.c371677882@nixpkgs.nixlore.dev>
In-Reply-To: <36588@nixpkgs.nixlore.dev>
References: <36588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36588#issuecomment-371677882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36588&attempt_id=99ded1d6-7b29-45b5-bd6f-70398778432f)

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 gtkdoc/__init__.py gtkdoc/check.py gtkdoc/common.py gtkdoc/config.py gtkdoc/fixxref.py gtkdoc/md_to_db.py gtkdoc/mkdb.py gtkdoc/mkhtml.py gtkdoc/mkman.py gtkdoc/mkpdf.py gtkdoc/rebase.py gtkdoc/scan.py gtkdoc/scangobj.py '/nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27/share/gtk-doc/python/gtkdoc'
make[2]: Leaving directory '/tmp/nix-build-gtk-doc-1.27.drv-0/gtk-doc-1.27'
make[1]: Leaving directory '/tmp/nix-build-gtk-doc-1.27.drv-0/gtk-doc-1.27'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27/lib  /nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27/bin 
patching script interpreter paths in /nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27
/nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27/bin/gtkdocize: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-gtk-doc-1.27.drv-0 in /nix/store/6i54qzjbf3645yavr53qbvm12ddr9y7b-gtk-doc-1.27...
```
