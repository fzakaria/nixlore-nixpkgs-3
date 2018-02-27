From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblogging: 1.0.5 -> 1.0.6
Date: Tue, 27 Feb 2018 05:43:51 +0000
Message-ID: <35781.c368754576@nixpkgs.nixlore.dev>
In-Reply-To: <35781@nixpkgs.nixlore.dev>
References: <35781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35781#issuecomment-368754576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35781&attempt_id=08b6df19-798c-4812-94e6-555160b2a7cb)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6
shrinking /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6/bin/stdlogctl
shrinking /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6/lib/liblogging-rfc3195.so.0.0.0
shrinking /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6/lib/liblogging-stdlog.so.0.1.0
gzipping man pages under /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6/lib  /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6/bin
patching script interpreter paths in /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6
checking for references to /build in /nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6...
/nix/store/g79ck34fy2zz64mjrwdjprv41lrwz7j0-liblogging-1.0.6
```
