From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: replace glibc-2.27 patch w/upstream variant
Date: Mon, 26 Mar 2018 20:06:28 +0000
Message-ID: <37888.c376294426@nixpkgs.nixlore.dev>
In-Reply-To: <37888@nixpkgs.nixlore.dev>
References: <37888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37888#issuecomment-376294426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37888&attempt_id=1e5395c0-5e7a-4b71-a925-cf7b4ae41d3d)

Attempted: xfsprogs

Partial log (click to expand)
```
shrinking /nix/store/n645c3nkbaqbcwscdwajwjz6bhsingw1-xfsprogs-4.14.0/lib/libxlog.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n645c3nkbaqbcwscdwajwjz6bhsingw1-xfsprogs-4.14.0/lib
patching script interpreter paths in /nix/store/n645c3nkbaqbcwscdwajwjz6bhsingw1-xfsprogs-4.14.0
checking for references to /tmp/nix-build-xfsprogs-4.14.0.drv-0 in /nix/store/n645c3nkbaqbcwscdwajwjz6bhsingw1-xfsprogs-4.14.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/v39s40qxxia6wcrj9n8gapag1lll7bjw-xfsprogs-4.14.0-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v39s40qxxia6wcrj9n8gapag1lll7bjw-xfsprogs-4.14.0-doc
checking for references to /tmp/nix-build-xfsprogs-4.14.0.drv-0 in /nix/store/v39s40qxxia6wcrj9n8gapag1lll7bjw-xfsprogs-4.14.0-doc...
/nix/store/wy4z3a0pln196777q00brv4bnzicbisj-xfsprogs-4.14.0-bin
```
