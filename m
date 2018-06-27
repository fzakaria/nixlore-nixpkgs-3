From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.41 -> 1.42
Date: Wed, 27 Jun 2018 15:39:16 +0000
Message-ID: <42652.c400722123@nixpkgs.nixlore.dev>
In-Reply-To: <42652@nixpkgs.nixlore.dev>
References: <42652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42652#issuecomment-400722123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42652&attempt_id=eab5b24f-0d23-4590-a56b-9d18ee597368)

Attempted: rclone

Partial log (click to expand)
```
/nix/store/a6482ri68hh8x5x3dfb28m1c7d7zy36g-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/a6482ri68hh8x5x3dfb28m1c7d7zy36g-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/a6482ri68hh8x5x3dfb28m1c7d7zy36g-rclone-1.42/share/go/src/github.com/ncw/rclone/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
checking for references to /build in /nix/store/a6482ri68hh8x5x3dfb28m1c7d7zy36g-rclone-1.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/gyyksn0x5wyyf3bn73xfd482aj5rs4lp-rclone-1.42-man
gzipping man pages under /nix/store/gyyksn0x5wyyf3bn73xfd482aj5rs4lp-rclone-1.42-man/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gyyksn0x5wyyf3bn73xfd482aj5rs4lp-rclone-1.42-man
checking for references to /build in /nix/store/gyyksn0x5wyyf3bn73xfd482aj5rs4lp-rclone-1.42-man...
/nix/store/j0lrbymfxk26ps6mnw6kl3qkwlf8bz7p-rclone-1.42-bin
```
