From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.7 -> 1.7.8
Date: Mon, 07 May 2018 13:46:45 +0000
Message-ID: <40124.c387069830@nixpkgs.nixlore.dev>
In-Reply-To: <40124@nixpkgs.nixlore.dev>
References: <40124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40124#issuecomment-387069830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40124&attempt_id=b621ba9b-4e6c-4331-a46a-3c9da1c70b57)

Attempted: alembic

Partial log (click to expand)
```
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/60plwjl28kaqw29i3bnnl69hwk7xpi1s-alembic-1.7.8
checking for references to /build in /nix/store/60plwjl28kaqw29i3bnnl69hwk7xpi1s-alembic-1.7.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/yn4kxqi9y4m2i44dl2y6a6acdy632lq4-alembic-1.7.8-lib
shrinking /nix/store/yn4kxqi9y4m2i44dl2y6a6acdy632lq4-alembic-1.7.8-lib/lib/libAlembic.so.1.7.8
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yn4kxqi9y4m2i44dl2y6a6acdy632lq4-alembic-1.7.8-lib/lib
patching script interpreter paths in /nix/store/yn4kxqi9y4m2i44dl2y6a6acdy632lq4-alembic-1.7.8-lib
checking for references to /build in /nix/store/yn4kxqi9y4m2i44dl2y6a6acdy632lq4-alembic-1.7.8-lib...
/nix/store/lhc6yqavik4pg4b5qidy12clh8hdbn7f-alembic-1.7.8-bin
```
