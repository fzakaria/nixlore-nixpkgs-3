From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodbus: 3.0.6 -> 3.1.4
Date: Tue, 27 Feb 2018 05:48:41 +0000
Message-ID: <35787.c368755322@nixpkgs.nixlore.dev>
In-Reply-To: <35787@nixpkgs.nixlore.dev>
References: <35787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35787#issuecomment-368755322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35787&attempt_id=4c75166b-a385-441e-8fa8-af0da93589b9)

Partial log (click to expand)
```
 /nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/mkdir -p '/nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4/lib/pkgconfig'
 /nix/store/zwa643yj8xw3jfsv1x349qy7d2fbzdz3-coreutils-8.29/bin/install -c -m 644 libmodbus.pc '/nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4/lib/pkgconfig'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4
shrinking /nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4/lib/libmodbus.so.5.1.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4/lib
patching script interpreter paths in /nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4
checking for references to /build in /nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4...
/nix/store/rac9bv8v0cn1g6mjd2psrv3vzzwlc7pg-libmodbus-3.1.4
```
