From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.49
Date: Wed, 28 Mar 2018 20:12:41 +0000
Message-ID: <38011.c377020380@nixpkgs.nixlore.dev>
In-Reply-To: <38011@nixpkgs.nixlore.dev>
References: <38011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38011#issuecomment-377020380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38011&attempt_id=5d64828a-e853-4ac1-9299-e315f7ddcd79)

Attempted: bluez

Partial log (click to expand)
```
cannot build derivation '/nix/store/rmzlh17imp6p2zk3hljka67bjybiq6ci-mesa-noglu-17.3.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yz7nmvrsr556v9bdq804xb3iq6fszw5r-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/093nabmmara51n1z9k7haa4hynm49vav-cairo-1.14.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8i72f0a77p867mpbz5c6bl33jxdw4822-absolute_gir_path.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/96h4hh54pmn2cp2ywa66b0mzr6zircff-python2.7-pycairo-1.15.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xfpmn9xkg0niw7gbdqjrzbq4blp1nmca-gobject-introspection-1.56.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j7lmz4knsmm1z5dgq4bqqqmfqjrq3w0c-python2.7-pygobject-3.26.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bxi7s3b6c4q0kbxq4xb4m4hpms061x39-python2.7-dbus-python-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rbs1ykxbb0vgfq9yhbvqax65cinqbmbp-bluez-5.49.drv': 2 dependencies couldn't be built
error: build of '/nix/store/rbs1ykxbb0vgfq9yhbvqax65cinqbmbp-bluez-5.49.drv' failed
```
