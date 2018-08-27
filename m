From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 21:51:03 +0000
Message-ID: <45679.c416380691@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416380691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=d1d88f5e-ce69-4bf1-8d0b-787a44464ea4)

Attempted: boost162

Partial log (click to expand)
```
shrinking /nix/store/ii23z557630ysz9dci6fr3c9nqdq7g8a-boost-1.62.0/lib/libboost_atomic.so.1.62.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ii23z557630ysz9dci6fr3c9nqdq7g8a-boost-1.62.0/lib
patching script interpreter paths in /nix/store/ii23z557630ysz9dci6fr3c9nqdq7g8a-boost-1.62.0
checking for references to /build in /nix/store/ii23z557630ysz9dci6fr3c9nqdq7g8a-boost-1.62.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/q5dmqvvsd6gncvgydyn2ddzwzz5x784x-boost-1.62.0-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q5dmqvvsd6gncvgydyn2ddzwzz5x784x-boost-1.62.0-dev
checking for references to /build in /nix/store/q5dmqvvsd6gncvgydyn2ddzwzz5x784x-boost-1.62.0-dev...
/nix/store/ii23z557630ysz9dci6fr3c9nqdq7g8a-boost-1.62.0
```
