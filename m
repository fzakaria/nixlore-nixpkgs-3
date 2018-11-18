From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uclibc: 1.0.30 -> 1.0.31
Date: Sun, 18 Nov 2018 07:23:24 +0000
Message-ID: <50549.c439673221@nixpkgs.nixlore.dev>
In-Reply-To: <50549@nixpkgs.nixlore.dev>
References: <50549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50549#issuecomment-439673221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50549&attempt_id=d6ad16cd-b051-47ee-867d-0cc026074310)

Attempted: uclibc

Partial log (click to expand)
```
  GEN extra/config/zconf.lex.c
  GEN extra/config/zconf.hash.c
  HOSTCC-o extra/config/zconf.tab.o
  HOSTCC extra/config/conf
***
*** Can't find default configuration "extra/Configs/defconfigs/aarch64/defconfig"!
***
make: *** [Makefile.in:508: defconfig] Error 1
builder for '/nix/store/hcxpwbhj72kzfjbxh0xaninkg076zw3h-uclibc-ng-1.0.31.drv' failed with exit code 2
error: build of '/nix/store/hcxpwbhj72kzfjbxh0xaninkg076zw3h-uclibc-ng-1.0.31.drv' failed
```
