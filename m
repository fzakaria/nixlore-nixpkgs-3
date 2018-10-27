From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: shrink runtime closure size by removing CONFIGURE_LINE
Date: Sat, 27 Oct 2018 23:11:55 +0000
Message-ID: <49315.c433662855@nixpkgs.nixlore.dev>
In-Reply-To: <49315@nixpkgs.nixlore.dev>
References: <49315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49315#issuecomment-433662855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49315&attempt_id=16ff1e88-4a4d-45fa-b88f-d5a81b085c49)

Attempted: vlc

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wi65cy2pz8icl1y3qa5a3lvqinzqpkf7-qtsvg-5.11.1-bin/lib
patching script interpreter paths in /nix/store/wi65cy2pz8icl1y3qa5a3lvqinzqpkf7-qtsvg-5.11.1-bin
checking for references to /build in /nix/store/wi65cy2pz8icl1y3qa5a3lvqinzqpkf7-qtsvg-5.11.1-bin...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/ljhnb0bzmv5kgnvhiq1l2d50qy48icms-qtsvg-5.11.1-dev/mkspecs/modules/qt_lib_svg_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/ljhnb0bzmv5kgnvhiq1l2d50qy48icms-qtsvg-5.11.1-dev/mkspecs/modules/qt_lib_svg.pri'...
postPatchMkspecs
cannot build derivation '/nix/store/fjrlk6qgdby135ddfk8ynxlmwvvp55b4-vlc-3.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fjrlk6qgdby135ddfk8ynxlmwvvp55b4-vlc-3.0.4.drv' failed
```
