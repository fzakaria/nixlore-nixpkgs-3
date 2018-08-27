From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 22:04:11 +0000
Message-ID: <45679.c416384122@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416384122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=ad201360-129c-4532-b41a-03021da7c157)

Attempted: boost

Partial log (click to expand)
```
shrinking /nix/store/i4dk9i2a1j181l25cmvszmrzpkij9jif-boost-1.67_0/lib/libboost_atomic.so.1.67.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4dk9i2a1j181l25cmvszmrzpkij9jif-boost-1.67_0/lib
patching script interpreter paths in /nix/store/i4dk9i2a1j181l25cmvszmrzpkij9jif-boost-1.67_0
checking for references to /build in /nix/store/i4dk9i2a1j181l25cmvszmrzpkij9jif-boost-1.67_0...
shrinking RPATHs of ELF executables and libraries in /nix/store/b07q8wly211774c2v5kwmjysrbxqrhbc-boost-1.67_0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b07q8wly211774c2v5kwmjysrbxqrhbc-boost-1.67_0-dev
checking for references to /build in /nix/store/b07q8wly211774c2v5kwmjysrbxqrhbc-boost-1.67_0-dev...
/nix/store/i4dk9i2a1j181l25cmvszmrzpkij9jif-boost-1.67_0
```
