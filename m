From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] firefox updates (59.0 -> 59.0.1, firefox-esr: 52.7.1esr -> 52.7.2esr)
Date: Sun, 18 Mar 2018 18:11:44 +0000
Message-ID: <37309.c374025923@nixpkgs.nixlore.dev>
In-Reply-To: <37309@nixpkgs.nixlore.dev>
References: <37309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37309#issuecomment-374025923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37309&attempt_id=36dce064-c21b-4ff2-b975-a561f1f9272d)

Attempted: nss

Partial log (click to expand)
```
collect2: error: ld returned 1 exit status
make[3]: *** [../../coreconf/rules.mk:291: Linux4.15_aarch64_gcc_glibc_PTH_64_OPT.OBJ/Linux_SINGLE_SHLIB/libfreeblpriv3.so] Error 1
make[3]: Leaving directory '/build/nss-3.35/nss/lib/freebl'
make[2]: *** [Makefile:627: libs] Error 2
make[2]: Leaving directory '/build/nss-3.35/nss/lib/freebl'
make[1]: *** [../coreconf/rules.mk:101: libs] Error 2
make[1]: Leaving directory '/build/nss-3.35/nss/lib'
make: *** [coreconf/rules.mk:101: libs] Error 2
builder for '/nix/store/b5hshyvy7l3h616pqz2fdh95xszdhzi4-nss-3.35.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/b5hshyvy7l3h616pqz2fdh95xszdhzi4-nss-3.35.drv' failed
```
