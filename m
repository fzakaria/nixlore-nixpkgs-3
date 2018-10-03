From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiredis: 0.13.3 -> 0.14.0
Date: Wed, 03 Oct 2018 19:03:01 +0000
Message-ID: <47793.c426759218@nixpkgs.nixlore.dev>
In-Reply-To: <47793@nixpkgs.nixlore.dev>
References: <47793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47793#issuecomment-426759218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47793&attempt_id=3a8c7a6a-42e6-4b11-ae5e-39debafb8b45)

Attempted: hiredis

Partial log (click to expand)
```
mkdir -p /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0/lib/pkgconfig
cp -pPR hiredis.pc /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0
shrinking /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0/lib/libhiredis.so.0.14
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0/lib
patching script interpreter paths in /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0
checking for references to /build in /nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0...
/nix/store/9r9iwf6w0jfpmxvrxkg09f29hkn2p2hq-hiredis-0.14.0
```
