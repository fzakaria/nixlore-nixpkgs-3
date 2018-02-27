From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.4.8 -> 3.4.9
Date: Tue, 27 Feb 2018 06:12:37 +0000
Message-ID: <35803.c368759098@nixpkgs.nixlore.dev>
In-Reply-To: <35803@nixpkgs.nixlore.dev>
References: <35803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35803#issuecomment-368759098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35803&attempt_id=d8bd4d8f-1718-4a90-8693-29adfa8393ce)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libsass-3.4.9'
make[1]: Leaving directory '/build/libsass-3.4.9'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pjywngkpyla4hj0dd15mi53vflzfy77b-libsass-3.4.9
shrinking /nix/store/pjywngkpyla4hj0dd15mi53vflzfy77b-libsass-3.4.9/lib/libsass.so.0.0.9
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjywngkpyla4hj0dd15mi53vflzfy77b-libsass-3.4.9/lib
patching script interpreter paths in /nix/store/pjywngkpyla4hj0dd15mi53vflzfy77b-libsass-3.4.9
checking for references to /build in /nix/store/pjywngkpyla4hj0dd15mi53vflzfy77b-libsass-3.4.9...
/nix/store/pjywngkpyla4hj0dd15mi53vflzfy77b-libsass-3.4.9
```
