From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: 1.5.0 -> 1.6.4
Date: Sun, 28 Oct 2018 00:38:45 +0000
Message-ID: <49307.c433666717@nixpkgs.nixlore.dev>
In-Reply-To: <49307@nixpkgs.nixlore.dev>
References: <49307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49307#issuecomment-433666717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49307&attempt_id=80635b4e-1f38-43ba-bae3-80ec9f579108)

Attempted: ahoviewer

Partial log (click to expand)
```
shrinking /nix/store/59gak3piajf93nlinjmwgy4qr2p8s2c9-gst-plugins-good-1.14.2/lib/gstreamer-1.0/libgstapetag.so
shrinking /nix/store/59gak3piajf93nlinjmwgy4qr2p8s2c9-gst-plugins-good-1.14.2/lib/gstreamer-1.0/libgstalphacolor.so
shrinking /nix/store/59gak3piajf93nlinjmwgy4qr2p8s2c9-gst-plugins-good-1.14.2/lib/gstreamer-1.0/libgstalpha.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/59gak3piajf93nlinjmwgy4qr2p8s2c9-gst-plugins-good-1.14.2/lib
patching script interpreter paths in /nix/store/59gak3piajf93nlinjmwgy4qr2p8s2c9-gst-plugins-good-1.14.2
checking for references to /build in /nix/store/59gak3piajf93nlinjmwgy4qr2p8s2c9-gst-plugins-good-1.14.2...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
cannot build derivation '/nix/store/hkzgz28kcmkaz1lsl71r3d35my509m2r-ahoviewer-1.6.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hkzgz28kcmkaz1lsl71r3d35my509m2r-ahoviewer-1.6.4.drv' failed
```
