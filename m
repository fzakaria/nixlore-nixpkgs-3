From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.6.6 -> 2.12.6.8
Date: Wed, 03 Oct 2018 23:24:30 +0000
Message-ID: <47831.c426835768@nixpkgs.nixlore.dev>
In-Reply-To: <47831@nixpkgs.nixlore.dev>
References: <47831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47831#issuecomment-426835768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47831&attempt_id=e4dc128b-c1d9-4de8-87b6-61611e6bb239)

Attempted: calc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8
shrinking /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8/lib/libcustcalc.so.2.12.6.8
shrinking /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8/lib/libcalc.so.2.12.6.8
shrinking /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8/bin/calc
gzipping man pages under /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8/lib  /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8/bin
patching script interpreter paths in /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8
checking for references to /build in /nix/store/pbdcmr4p95ghnr13lya6vhii4fa3r00l-calc-2.12.6.8...
```
