From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmime3: 3.2.1 -> 3.2.3
Date: Tue, 27 Nov 2018 17:50:24 +0000
Message-ID: <51125.c442153518@nixpkgs.nixlore.dev>
In-Reply-To: <51125@nixpkgs.nixlore.dev>
References: <51125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51125#issuecomment-442153518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51125&attempt_id=103c4ed9-08b4-4d95-9f92-fae9c9dece55)

Attempted: gmime, gmime3

Partial log (click to expand)
```
shrinking /nix/store/shy04spmrk8x3x7m1xhfrc9gfc5b2qsq-gmime-3.2.3/lib/libgmime-3.0.so.0.201.2
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shy04spmrk8x3x7m1xhfrc9gfc5b2qsq-gmime-3.2.3/lib
patching script interpreter paths in /nix/store/shy04spmrk8x3x7m1xhfrc9gfc5b2qsq-gmime-3.2.3
checking for references to /build in /nix/store/shy04spmrk8x3x7m1xhfrc9gfc5b2qsq-gmime-3.2.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/d62g50l6bdcya44qy3ih299qjvg8ikjb-gmime-3.2.3-dev
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d62g50l6bdcya44qy3ih299qjvg8ikjb-gmime-3.2.3-dev/lib
patching script interpreter paths in /nix/store/d62g50l6bdcya44qy3ih299qjvg8ikjb-gmime-3.2.3-dev
checking for references to /build in /nix/store/d62g50l6bdcya44qy3ih299qjvg8ikjb-gmime-3.2.3-dev...
```
