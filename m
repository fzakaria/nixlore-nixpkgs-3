From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaxg: init at 2018-07-20
Date: Wed, 25 Jul 2018 04:50:16 +0000
Message-ID: <43866.c407632374@nixpkgs.nixlore.dev>
In-Reply-To: <43866@nixpkgs.nixlore.dev>
References: <43866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43866#issuecomment-407632374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43866&attempt_id=f5c03276-71c5-4578-8eac-cff737510d71)

Attempted: yaxg

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l372vlv7dldnfngswdr3pisc4lv37w4m-yaxg-unstable-2018-05-03
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l372vlv7dldnfngswdr3pisc4lv37w4m-yaxg-unstable-2018-05-03/bin
patching script interpreter paths in /nix/store/l372vlv7dldnfngswdr3pisc4lv37w4m-yaxg-unstable-2018-05-03
/nix/store/l372vlv7dldnfngswdr3pisc4lv37w4m-yaxg-unstable-2018-05-03/bin/.yaxg-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/l372vlv7dldnfngswdr3pisc4lv37w4m-yaxg-unstable-2018-05-03...
/nix/store/l372vlv7dldnfngswdr3pisc4lv37w4m-yaxg-unstable-2018-05-03
```
