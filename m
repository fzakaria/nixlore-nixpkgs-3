From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.13.0 -> 1.14.0
Date: Thu, 08 Mar 2018 15:39:09 +0000
Message-ID: <36486.c371524805@nixpkgs.nixlore.dev>
In-Reply-To: <36486@nixpkgs.nixlore.dev>
References: <36486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36486#issuecomment-371524805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36486&attempt_id=72c4b513-0de4-418d-b308-069630e3f80d)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/c-ares-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0
shrinking /nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0/lib/libcares.so.2.2.0
gzipping man pages under /nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0/lib
patching script interpreter paths in /nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0
checking for references to /build in /nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0...
/nix/store/g605c6ciwsyjyl4g06wr7yr0amrfkyil-c-ares-1.14.0
```
