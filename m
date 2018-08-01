From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lightgbm
Date: Wed, 01 Aug 2018 19:10:01 +0000
Message-ID: <31954.c409688679@nixpkgs.nixlore.dev>
In-Reply-To: <31954@nixpkgs.nixlore.dev>
References: <31954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31954#issuecomment-409688679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31954&attempt_id=ef31acaa-976c-4468-aeac-f74d47a83ab7)

Attempted: python36Packages.lightgbm, python27Packages.lightgbm

Partial log (click to expand)
```
/build/lightgbm-2.0.10
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7c746j035f7wgc03bk9v33ps2akfcq5f-python3.6-lightgbm-2.0.10
shrinking /nix/store/7c746j035f7wgc03bk9v33ps2akfcq5f-python3.6-lightgbm-2.0.10/lib/python3.6/site-packages/lightgbm/lib_lightgbm.so
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c746j035f7wgc03bk9v33ps2akfcq5f-python3.6-lightgbm-2.0.10/lib
patching script interpreter paths in /nix/store/7c746j035f7wgc03bk9v33ps2akfcq5f-python3.6-lightgbm-2.0.10
checking for references to /build in /nix/store/7c746j035f7wgc03bk9v33ps2akfcq5f-python3.6-lightgbm-2.0.10...
/nix/store/7c746j035f7wgc03bk9v33ps2akfcq5f-python3.6-lightgbm-2.0.10
/nix/store/hl9z7cxxpv4rc6jzv8hms3b1qw4xr0gr-python2.7-lightgbm-2.0.10
```
