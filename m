From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] uclibc: Bump and clean
Date: Thu, 10 May 2018 04:36:15 +0000
Message-ID: <40268.c387949557@nixpkgs.nixlore.dev>
In-Reply-To: <40268@nixpkgs.nixlore.dev>
References: <40268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40268#issuecomment-387949557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40268&attempt_id=b7fde08b-25a3-4b02-9934-6cf47df29821)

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
builder for '/nix/store/67fv1gk8pv558ifna5ih2j5y54y7pfwb-uclibc-ng-1.0.30.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/67fv1gk8pv558ifna5ih2j5y54y7pfwb-uclibc-ng-1.0.30.drv' failed
```
