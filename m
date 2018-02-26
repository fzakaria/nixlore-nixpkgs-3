From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blktrace: 1.1.0 -> 1.2.0
Date: Mon, 26 Feb 2018 01:49:18 +0000
Message-ID: <35561.c368367763@nixpkgs.nixlore.dev>
In-Reply-To: <35561@nixpkgs.nixlore.dev>
References: <35561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35561#issuecomment-368367763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35561&attempt_id=1671d80d-02c4-4b78-a917-28b815c1ee5d)

Partial log (click to expand)
```
shrinking /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0/bin/verify_blkparse
shrinking /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0/bin/blktrace
shrinking /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0/bin/blkparse
gzipping man pages under /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0/bin
patching script interpreter paths in /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0
/nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0/bin/btrace: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0...
/nix/store/qgqn4fs9cj5zb3wy4qq71wv8qx0qa7nn-blktrace-1.2.0
```
