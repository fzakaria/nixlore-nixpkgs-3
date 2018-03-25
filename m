From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.48 -> 5.49
Date: Sun, 25 Mar 2018 23:37:06 +0000
Message-ID: <37783.c376013013@nixpkgs.nixlore.dev>
In-Reply-To: <37783@nixpkgs.nixlore.dev>
References: <37783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37783#issuecomment-376013013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37783&attempt_id=3df95f3b-1266-4e11-ada0-dbacfa9c9b7d)

Attempted: bluez

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/z527k2jgam2wrfd2xhxglqz28zl83xxz-python2.7-pygobject-3.26.1
checking for references to /build in /nix/store/z527k2jgam2wrfd2xhxglqz28zl83xxz-python2.7-pygobject-3.26.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/n2bxf8gvjk770g8pr6bm7rzc2zcv17jc-python2.7-pygobject-3.26.1-dev
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n2bxf8gvjk770g8pr6bm7rzc2zcv17jc-python2.7-pygobject-3.26.1-dev/lib
patching script interpreter paths in /nix/store/n2bxf8gvjk770g8pr6bm7rzc2zcv17jc-python2.7-pygobject-3.26.1-dev
checking for references to /build in /nix/store/n2bxf8gvjk770g8pr6bm7rzc2zcv17jc-python2.7-pygobject-3.26.1-dev...
cannot build derivation '/nix/store/9cq46bb31ivycs97cpkxmvl2ppm3yf0r-python2.7-dbus-python-1.2.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ykbab5wqck47akpkrsnxv1280q07l30r-bluez-5.49.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ykbab5wqck47akpkrsnxv1280q07l30r-bluez-5.49.drv' failed
```
