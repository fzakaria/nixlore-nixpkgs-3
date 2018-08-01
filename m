From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lightgbm
Date: Wed, 01 Aug 2018 19:04:08 +0000
Message-ID: <31954.c409686975@nixpkgs.nixlore.dev>
In-Reply-To: <31954@nixpkgs.nixlore.dev>
References: <31954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31954#issuecomment-409686975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31954&attempt_id=c1bcd663-d86e-428b-8058-3e35707717d6)

Attempted: python36Packages.lightgbm, python27Packages.lightgbm

Partial log (click to expand)
```
/build/lightgbm-2.0.10
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lv09c56h365lli9zj75b41isqmxa2rg6-python3.6-lightgbm-2.0.10
shrinking /nix/store/lv09c56h365lli9zj75b41isqmxa2rg6-python3.6-lightgbm-2.0.10/lib/python3.6/site-packages/lightgbm/lib_lightgbm.so
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lv09c56h365lli9zj75b41isqmxa2rg6-python3.6-lightgbm-2.0.10/lib
patching script interpreter paths in /nix/store/lv09c56h365lli9zj75b41isqmxa2rg6-python3.6-lightgbm-2.0.10
checking for references to /build in /nix/store/lv09c56h365lli9zj75b41isqmxa2rg6-python3.6-lightgbm-2.0.10...
/nix/store/lv09c56h365lli9zj75b41isqmxa2rg6-python3.6-lightgbm-2.0.10
/nix/store/7w5zyac26d3bzccm2jlyf3hlc1pr0fdc-python2.7-lightgbm-2.0.10
```
