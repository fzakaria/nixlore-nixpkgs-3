From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 03:15:13 +0000
Message-ID: <36893.c372891031@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372891031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36893&attempt_id=7eb39862-66bc-4bfd-89c0-df4007f83ddb)

Attempted: glib-networking

Partial log (click to expand)
```
shrinking /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0/lib/gio/modules/libgiognutls.so
shrinking /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0/lib/gio/modules/libgiolibproxy.so
shrinking /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0/lib/gio/modules/libgiognomeproxy.so
shrinking /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0/libexec/glib-pacrunner
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0/lib  /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0/libexec
patching script interpreter paths in /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0
checking for references to /build in /nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0...
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
/nix/store/lpgy73pf4hkspl2f6gjwml20qijq1azn-glib-networking-2.56.0
```
