From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.6.2 -> 27.7.2
Date: Sun, 18 Feb 2018 02:44:37 +0000
Message-ID: <35090.c366488243@nixpkgs.nixlore.dev>
In-Reply-To: <35090@nixpkgs.nixlore.dev>
References: <35090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35090#issuecomment-366488243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35090&attempt_id=faec1e4d-effd-4db2-a566-7e85f883bcc2)

Partial log (click to expand)
```
 4:11.43 /build/palemoon-src/nsprpub/lib/libc/src/plvrsion.c:88:17: warning: variable 'dummy' set but not used [-Wunused-but-set-variable]
 4:11.43      const char *dummy;
 4:11.43                  ^
 4:34.83 make[3]: *** [/build/palemoon-src/config/recurse.mk:37: export] Error 2
 4:34.83 make[2]: *** [/build/palemoon-src/config/rules.mk:541: default] Error 2
 4:34.83 make[1]: *** [/build/palemoon-src/client.mk:399: realbuild] Error 2
 4:34.83 make: *** [client.mk:171: build] Error 2
 4:34.88 38 compiler warnings present.
builder for '/nix/store/j7m34zjwc60prk504p7xqzc82zz2shw8-palemoon-27.7.2.drv' failed with exit code 2
error: build of '/nix/store/j7m34zjwc60prk504p7xqzc82zz2shw8-palemoon-27.7.2.drv' failed
```
