From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: 2.1.6 -> 2.1.8, extend workaround to include musl
Date: Mon, 26 Mar 2018 00:17:27 +0000
Message-ID: <37810.c376015660@nixpkgs.nixlore.dev>
In-Reply-To: <37810@nixpkgs.nixlore.dev>
References: <37810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37810#issuecomment-376015660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37810&attempt_id=72442915-86b1-46f8-bd50-f5bbd06d9f1a)

Attempted: udisks, udisks2

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pwgrga96hrjwyrd6k88rghw26bvm9yrr-gtk-doc-1.27
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwgrga96hrjwyrd6k88rghw26bvm9yrr-gtk-doc-1.27/lib  /nix/store/pwgrga96hrjwyrd6k88rghw26bvm9yrr-gtk-doc-1.27/bin
patching script interpreter paths in /nix/store/pwgrga96hrjwyrd6k88rghw26bvm9yrr-gtk-doc-1.27
/nix/store/pwgrga96hrjwyrd6k88rghw26bvm9yrr-gtk-doc-1.27/bin/gtkdocize: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/pwgrga96hrjwyrd6k88rghw26bvm9yrr-gtk-doc-1.27...
cannot build derivation '/nix/store/2yf9fqsib2z2j8pplpif9379z4pd60rz-polkit-0.113.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rwpd5jywwm2np74r017lafj73snalzrk-udisks-2.1.8.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rwpd5jywwm2np74r017lafj73snalzrk-udisks-2.1.8.drv' failed
```
