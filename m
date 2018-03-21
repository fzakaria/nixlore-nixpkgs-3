From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tortoisehg: 4.5 -> 4.5.2
Date: Wed, 21 Mar 2018 06:02:30 +0000
Message-ID: <37129.c374840865@nixpkgs.nixlore.dev>
In-Reply-To: <37129@nixpkgs.nixlore.dev>
References: <37129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37129#issuecomment-374840865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37129&attempt_id=af3c0e22-4aed-4c33-97cb-cf0f8418b8c9)

Attempted: tortoisehg

Partial log (click to expand)
```
cannot build derivation '/nix/store/ivfwq0hxfrv9al3zv946i9q0wjj9xrcs-gtk+-2.24.32.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/lrfjbfaxw0rlqh3r0sa03c6kaw4lza43-python2.7-dbus-python-1.2.4.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/yq43hghivgc1kjcbx9kdwqdnr9kz94dk-dlopen-gtkstyle.diff.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/09vxrk5854idm0ss8qkyfg81hmvmd4qn-qt-4.8.7.drv': 37 dependencies couldn't be built
cannot build derivation '/nix/store/8a3mn873x9v3d7m0mqi7icy9fhfh5cr3-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bgsq0ywws0dw3q1rbkvqwvina8y1lk0i-python2.7-PyQt-x11-gpl-4.12.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/jxap8qhi9kfcbsdc8wpw9vwlwxx4nj12-qscintilla-qt4-2.9.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/22hvm992kk66w93calc0nmv2qw59rz9m-python2.7-qscintilla-2.9.4.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/94if8abnh0zx5ig9al1a8a0d8ynkhr10-tortoisehg-4.5.2.drv': 12 dependencies couldn't be built
error: build of '/nix/store/94if8abnh0zx5ig9al1a8a0d8ynkhr10-tortoisehg-4.5.2.drv' failed
```
