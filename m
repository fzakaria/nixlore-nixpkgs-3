From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaxg: init at 2018-07-20
Date: Wed, 25 Jul 2018 04:47:37 +0000
Message-ID: <43866.c407632021@nixpkgs.nixlore.dev>
In-Reply-To: <43866@nixpkgs.nixlore.dev>
References: <43866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43866#issuecomment-407632021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43866&attempt_id=834374e9-7e61-47ba-bdcd-977b6ee6ea08)

Attempted: yaxg

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dp4vslijlf7vlisbzijg4rjgrhw7ziv2-yaxg-unstable-2018-05-03
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dp4vslijlf7vlisbzijg4rjgrhw7ziv2-yaxg-unstable-2018-05-03/bin
patching script interpreter paths in /nix/store/dp4vslijlf7vlisbzijg4rjgrhw7ziv2-yaxg-unstable-2018-05-03
/nix/store/dp4vslijlf7vlisbzijg4rjgrhw7ziv2-yaxg-unstable-2018-05-03/bin/.yaxg-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dp4vslijlf7vlisbzijg4rjgrhw7ziv2-yaxg-unstable-2018-05-03...
/nix/store/dp4vslijlf7vlisbzijg4rjgrhw7ziv2-yaxg-unstable-2018-05-03
```
