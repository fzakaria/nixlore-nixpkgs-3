From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: don't build with dblatex by default
Date: Mon, 17 Sep 2018 00:37:30 +0000
Message-ID: <46761.c421860877@nixpkgs.nixlore.dev>
In-Reply-To: <46761@nixpkgs.nixlore.dev>
References: <46761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46761#issuecomment-421860877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46761&attempt_id=7b3baa46-5711-4ee2-8a6f-ce2ba1d196ce)

Attempted: gtk-doc

Partial log (click to expand)
```
cannot build derivation '/nix/store/gni15n79s5ibrvw6ccpxjjh3vnl42va7-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/sci9xi0zp5w7j6c5bb0cdnlkylgvsqg7-python2.7-bootstrapped-pip-18.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/mzkrw7kdmjajsyjm3r939kcs37d4mgrp-libxml2+py-2.9.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lswhywi289nyvywrvjxhhsc0nf844b85-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/5ir5r41qy73xy5vyrnvbmd7g55dvkl84-python2.7-setuptools-40.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/50w140wq3xjff2cb72w87csjhyi9njyf-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/xrs9vcaji7af5x2218vjvyavn83g0k05-itstool-2.0.2.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sysryshlixd8m9vbzzzc0n6qmq7grqy1-python2.7-six-1.11.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ql8yc17mx8y7yfg7rrp5smzcbwazvsgv-gtk-doc-1.28.drv': 15 dependencies couldn't be built
error: build of '/nix/store/ql8yc17mx8y7yfg7rrp5smzcbwazvsgv-gtk-doc-1.28.drv' failed
```
