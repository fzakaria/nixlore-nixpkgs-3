From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.6.8 -> 1.7.990
Date: Wed, 21 Mar 2018 03:16:31 +0000
Message-ID: <37514.c374823697@nixpkgs.nixlore.dev>
In-Reply-To: <37514@nixpkgs.nixlore.dev>
References: <37514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37514#issuecomment-374823697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37514&attempt_id=c78aef2e-4530-4918-9d7d-83bd6828e1c1)

Attempted: modemmanager

Partial log (click to expand)
```
cannot build derivation '/nix/store/pblibxxry2s8wfg388pl1kwz2wbgdb3q-harfbuzz-1.7.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/r81mgfp1ak5j22lzw72sh5cm6f0a7ccf-gobject-introspection-1.54.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/czm0j5nm6jirffrpdybd53anrbf6idx6-harfbuzz-icu-1.7.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/j54wrbhxj74954i1qn5agswxnmzghc6r-texlive-core-big.bin-2017.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/i4ybc3d6kdayzllk465v236n7c4wf9aw-texlive-combined-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m1zd0qcnmqvdy3px0r05n8vfvc43qsn3-dblatex-0.3.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7hgxssawi9qps4cszx00swqa8f3jzz5q-gtk-doc-1.27.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/4gkq8fjaab1m9va2fdylxnzqxyfj0dzl-polkit-0.113.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/7h5kvvg0c1kcdiiv625bcd2kxk909riy-ModemManager-1.7.990.drv': 11 dependencies couldn't be built
error: build of '/nix/store/7h5kvvg0c1kcdiiv625bcd2kxk909riy-ModemManager-1.7.990.drv' failed
```
