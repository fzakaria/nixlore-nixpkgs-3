From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.6 -> 0.5.8
Date: Thu, 08 Mar 2018 02:03:23 +0000
Message-ID: <36471.c371352900@nixpkgs.nixlore.dev>
In-Reply-To: <36471@nixpkgs.nixlore.dev>
References: <36471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36471#issuecomment-371352900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36471&attempt_id=d2cee763-17b5-41a3-8063-5a51b7b123f5)

Partial log (click to expand)
```
shrinking /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/lib/baresip/modules/ice.so
shrinking /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/lib/baresip/modules/turn.so
shrinking /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/lib/baresip/modules/stun.so
shrinking /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/lib/baresip/modules/dtmfio.so
shrinking /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/bin/baresip
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/lib  /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8/bin
patching script interpreter paths in /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8
checking for references to /build in /nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8...
/nix/store/6l1b73b8cd7pqjdv5xsldah72d7r63wj-baresip-0.5.8
```
