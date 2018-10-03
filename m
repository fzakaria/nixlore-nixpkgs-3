From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiredis: 0.13.3 -> 0.14.0
Date: Wed, 03 Oct 2018 19:02:36 +0000
Message-ID: <47793.c426759054@nixpkgs.nixlore.dev>
In-Reply-To: <47793@nixpkgs.nixlore.dev>
References: <47793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47793#issuecomment-426759054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47793&attempt_id=5e2bb2a7-ddd9-4722-ba93-dd9fd949ab5e)

Attempted: hiredis

Partial log (click to expand)
```
mkdir -p /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0/lib/pkgconfig
cp -pPR hiredis.pc /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0
shrinking /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0/lib/libhiredis.so.0.14
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0/lib
patching script interpreter paths in /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0
checking for references to /build in /nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0...
/nix/store/6i5m34prm2iq1sasw25gq0ya1f241jhi-hiredis-0.14.0
```
