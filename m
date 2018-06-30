From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: 1.0.44 -> 2.3.0
Date: Sat, 30 Jun 2018 19:02:33 +0000
Message-ID: <42733.c401560030@nixpkgs.nixlore.dev>
In-Reply-To: <42733@nixpkgs.nixlore.dev>
References: <42733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42733#issuecomment-401560030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42733&attempt_id=8e892c7b-ae8f-439f-87dc-ab90897d5e64)

Attempted: keybase-gui

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb
shrinking /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/Keybase
shrinking /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/libffmpeg.so
shrinking /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/libnode.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb/bin
patching script interpreter paths in /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb
/nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb/share/keybase/post_install.sh: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb...
/nix/store/4rj3l87lfbm0j8lri692qfmww0fna51r-keybase-gui-2.3.0-20180627160031.8e0438e6fb
```
