From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpc-qt: 18.03 -> 18.08
Date: Wed, 08 Aug 2018 23:29:30 +0000
Message-ID: <44746.c411586457@nixpkgs.nixlore.dev>
In-Reply-To: <44746@nixpkgs.nixlore.dev>
References: <44746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44746#issuecomment-411586457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44746&attempt_id=966a4555-dba9-4d4b-bdb7-64b301d7fda9)

Attempted: mpc-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bzhld20gr47l0lchqry3wl9mvbxi2nrl-mpc-qt-18.08
shrinking /nix/store/bzhld20gr47l0lchqry3wl9mvbxi2nrl-mpc-qt-18.08/bin/mpc-qt
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bzhld20gr47l0lchqry3wl9mvbxi2nrl-mpc-qt-18.08/bin
patching script interpreter paths in /nix/store/bzhld20gr47l0lchqry3wl9mvbxi2nrl-mpc-qt-18.08
checking for references to /build in /nix/store/bzhld20gr47l0lchqry3wl9mvbxi2nrl-mpc-qt-18.08...
postPatchMkspecs
postPatchMkspecs
/nix/store/bzhld20gr47l0lchqry3wl9mvbxi2nrl-mpc-qt-18.08
```
