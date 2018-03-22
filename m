From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmakeWithQt4Gui: 3.10.2 -> 3.10.3
Date: Thu, 22 Mar 2018 15:02:30 +0000
Message-ID: <37626.c375338328@nixpkgs.nixlore.dev>
In-Reply-To: <37626@nixpkgs.nixlore.dev>
References: <37626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37626#issuecomment-375338328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37626&attempt_id=89606d13-3a04-4e8c-bb92-1eef6802fee3)

Attempted: cmakeWithQt4Gui

Partial log (click to expand)
```
cannot build derivation '/nix/store/78173wvwn0dxn09yd06i5vxbzcblyj0f-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ggbxi7zzjvpd8icfnrf119ja7szxibbm-texlive-combined-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4p3x6mxfb0qhzirziilbpksaff6bf0s7-dblatex-0.3.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4qy3nk8gkl9dw8fz5yxwsh6dllfym13g-gtk-doc-1.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w53wwpb5xn36b93r1wzdd2ar5grqqi7g-gdk-pixbuf-2.36.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2n4ni5s6y8cfwbmyhhdaff1z96704y3g-gtk+-2.24.32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rmwlnv3pm298iz6w5pknkgbcafrdibkq-dlopen-gtkstyle.diff.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bc598qdgw6dgbvd2b0bd2cy1nrxwd7f3-qt-4.8.7.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7m67a8p078rnpf9b0v0m4lzm197rv1b2-cmake-cursesUI-qt4UI-3.10.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7m67a8p078rnpf9b0v0m4lzm197rv1b2-cmake-cursesUI-qt4UI-3.10.2.drv' failed
```
