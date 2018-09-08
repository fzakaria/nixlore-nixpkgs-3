From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kconfig-frontends: update and fixups
Date: Sat, 08 Sep 2018 00:53:03 +0000
Message-ID: <46351.c419600317@nixpkgs.nixlore.dev>
In-Reply-To: <46351@nixpkgs.nixlore.dev>
References: <46351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46351#issuecomment-419600317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46351&attempt_id=7beba4dd-89dd-42ce-964c-ca83e53b83c4)

Attempted: kconfig-frontends

Partial log (click to expand)
```
                                        ^
                                        "%s",
./libs/parser/lkc.h:34:17: note: expanded from macro '_'
#define _(text) gettext(text)
                ^
10 errors generated.
make[1]: *** [Makefile:1464: frontends/conf/frontends_conf_kconfig_conf-conf.o] Error 1
make: *** [Makefile:889: all] Error 2
builder for '/nix/store/has63l0w238vsl9bqh44ls1wl9iz5zk1-kconfig-frontends-4.11.0.1.drv' failed with exit code 2
error: build of '/nix/store/has63l0w238vsl9bqh44ls1wl9iz5zk1-kconfig-frontends-4.11.0.1.drv' failed
```
