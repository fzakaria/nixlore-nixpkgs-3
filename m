From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Uclibc 18.03
Date: Thu, 10 May 2018 04:43:19 +0000
Message-ID: <40269.c387950380@nixpkgs.nixlore.dev>
In-Reply-To: <40269@nixpkgs.nixlore.dev>
References: <40269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40269#issuecomment-387950380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40269&attempt_id=0f1c672c-a526-44fa-bf60-f15466b6dbcb)

Attempted: uclibc

The following builds were skipped because they don't evaluate on aarch64-linux: xbursttools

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
builder for '/nix/store/mij9kpyf8id63i0f2bkp4nwbs5zx32lx-uclibc-ng-1.0.30.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/mij9kpyf8id63i0f2bkp4nwbs5zx32lx-uclibc-ng-1.0.30.drv' failed
```
