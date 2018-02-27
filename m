From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: 4.8.0 -> 4.9.0
Date: Tue, 27 Feb 2018 05:55:00 +0000
Message-ID: <35794.c368756336@nixpkgs.nixlore.dev>
In-Reply-To: <35794@nixpkgs.nixlore.dev>
References: <35794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35794#issuecomment-368756336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35794&attempt_id=5f735d33-61d9-468d-a5c0-c0b08bede8ef)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.9.0/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0
shrinking /nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0/lib/libpfm.so.4.9.0
gzipping man pages under /nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0/lib
patching script interpreter paths in /nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0
checking for references to /build in /nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0...
/nix/store/wwkml2igm6jcx7hz3c51mbw8h46x92sk-libpfm-4.9.0
```
