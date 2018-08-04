From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_433: 2018-02-23 -> 18.05
Date: Sat, 04 Aug 2018 14:59:34 +0000
Message-ID: <44453.c410455368@nixpkgs.nixlore.dev>
In-Reply-To: <44453@nixpkgs.nixlore.dev>
References: <44453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44453#issuecomment-410455368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44453&attempt_id=61f2cca0-198a-4c55-a7a5-e95f19c1717e)

Attempted: rtl_433

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05
shrinking /nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05/bin/rtl_433
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05/lib  /nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05/bin
patching script interpreter paths in /nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05
checking for references to /build in /nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05...
/nix/store/qmnz6kxs8mmgdsqnz2s1n5byz0r5j04c-rtl_433-18.05
```
