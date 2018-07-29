From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.04 -> 13.05
Date: Sun, 29 Jul 2018 21:56:53 +0000
Message-ID: <44112.c408708745@nixpkgs.nixlore.dev>
In-Reply-To: <44112@nixpkgs.nixlore.dev>
References: <44112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44112#issuecomment-408708745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44112&attempt_id=f89ff407-7ec3-4767-baee-a29ed693fa26)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0n77xdwm5shf95xbsnrv0znwyx0gxym5-nextcloud-13.0.5
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0n77xdwm5shf95xbsnrv0znwyx0gxym5-nextcloud-13.0.5/lib
patching script interpreter paths in /nix/store/0n77xdwm5shf95xbsnrv0znwyx0gxym5-nextcloud-13.0.5
checking for references to /build in /nix/store/0n77xdwm5shf95xbsnrv0znwyx0gxym5-nextcloud-13.0.5...
/nix/store/0n77xdwm5shf95xbsnrv0znwyx0gxym5-nextcloud-13.0.5
```
