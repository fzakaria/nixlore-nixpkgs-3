From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: 1.25 -> 1.27
Date: Fri, 09 Mar 2018 01:00:22 +0000
Message-ID: <36588.c371677877@nixpkgs.nixlore.dev>
In-Reply-To: <36588@nixpkgs.nixlore.dev>
References: <36588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36588#issuecomment-371677877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36588&attempt_id=72d76b79-3b93-48a7-84da-05d9c86f4767)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 gtk-doc.pc '/nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27/share/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27/share/gtk-doc/python/gtkdoc'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 gtkdoc/__init__.py gtkdoc/check.py gtkdoc/common.py gtkdoc/config.py gtkdoc/fixxref.py gtkdoc/md_to_db.py gtkdoc/mkdb.py gtkdoc/mkhtml.py gtkdoc/mkman.py gtkdoc/mkpdf.py gtkdoc/rebase.py gtkdoc/scan.py gtkdoc/scangobj.py '/nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27/share/gtk-doc/python/gtkdoc'
make[2]: Leaving directory '/private/tmp/nix-build-gtk-doc-1.27.drv-0/gtk-doc-1.27'
make[1]: Leaving directory '/private/tmp/nix-build-gtk-doc-1.27.drv-0/gtk-doc-1.27'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27/lib  /nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27/bin
patching script interpreter paths in /nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27
/nix/store/i9vwbdq0wp2jyj6jzyj6xfn4ww4jvf04-gtk-doc-1.27/bin/gtkdocize: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
```
