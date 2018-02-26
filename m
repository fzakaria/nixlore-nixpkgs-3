From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.0.1 -> 1.0.2
Date: Mon, 26 Feb 2018 02:07:02 +0000
Message-ID: <35598.c368369847@nixpkgs.nixlore.dev>
In-Reply-To: <35598@nixpkgs.nixlore.dev>
References: <35598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35598#issuecomment-368369847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35598&attempt_id=9493ad1b-e915-4cf1-ab95-781ec91153fd)

Partial log (click to expand)
```
shrinking /nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2/bin/containerd-shim
cannot find section .dynamic
shrinking /nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2/bin/containerd-stress
shrinking /nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2/bin/ctr
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2/bin
patching script interpreter paths in /nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2
checking for references to /build in /nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2...
cannot find section .dynamic
/nix/store/5qx9jisqzyha30bb49hmh5j11nwcbbqv-containerd-1.0.2
```
