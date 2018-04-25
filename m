From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Various work on broken packages
Date: Wed, 25 Apr 2018 05:53:17 +0000
Message-ID: <39465.c384168657@nixpkgs.nixlore.dev>
In-Reply-To: <39465@nixpkgs.nixlore.dev>
References: <39465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39465#issuecomment-384168657
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39465&attempt_id=06830e17-9c7a-4336-b8b6-1ff382be6185)

Attempted: glibmm, gn, inkscape, libdvdnav, libmtp, live555, schroedinger

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3/bin
patching script interpreter paths in /nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3
/nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3/share/inkscape/extensions/dpiswitcher.py: interpreter directive changed from "/usr/bin/env python " to "/nix/store/80f9ipd5gr5ai45wcdgazcn0vbiy4l67-python-2.7.14-env/bin/python"
/nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3/share/inkscape/extensions/ungroup_deep.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/80f9ipd5gr5ai45wcdgazcn0vbiy4l67-python-2.7.14-env/bin/python"
/nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3/share/inkscape/extensions/voronoi.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/80f9ipd5gr5ai45wcdgazcn0vbiy4l67-python-2.7.14-env/bin/python"
/nix/store/1ll0rxg5d69rc0jchv690bpi19i52266-inkscape-0.92.3/share/inkscape/extensions/voronoi2svg.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/80f9ipd5gr5ai45wcdgazcn0vbiy4l67-python-2.7.14-env/bin/python"
error: build of '/nix/store/sh1nndy8rh01lmf7rijl0jyr73dzsysh-gn.drv' failed
```
