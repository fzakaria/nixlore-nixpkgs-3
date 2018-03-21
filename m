From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] libva: make `libva-full` the default
Date: Wed, 21 Mar 2018 01:12:04 +0000
Message-ID: <35115.c374808902@nixpkgs.nixlore.dev>
In-Reply-To: <35115@nixpkgs.nixlore.dev>
References: <35115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35115#issuecomment-374808902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35115&attempt_id=8eebea49-3f35-4ec4-8a9e-017017f56c2a)

Attempted: libva

Partial log (click to expand)
```
shrinking /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0/lib/libva-wayland.so.2.100.0
shrinking /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0/lib/libva-glx.so.2.100.0
shrinking /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0/lib/libva-x11.so.2.100.0
shrinking /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0/lib/libva-drm.so.2.100.0
shrinking /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0/lib/libva.so.2.100.0
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0/lib
patching script interpreter paths in /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0
checking for references to /build in /nix/store/3rqdf4qbh5fhr7kpyy7j7xan55g5my52-libva-full-2.1.0...
/nix/store/q9n0bhawc5z8prh5h9bgrpvq6jc28b98-libva-full-2.1.0-dev
```
