From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminology: 1.2.0 -> 1.2.1
Date: Mon, 14 May 2018 23:41:42 +0000
Message-ID: <40524.c388996677@nixpkgs.nixlore.dev>
In-Reply-To: <40524@nixpkgs.nixlore.dev>
References: <40524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40524#issuecomment-388996677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40524&attempt_id=262af96a-2397-4a92-801e-e2795a862cc7)

Attempted: enlightenment.terminology

Partial log (click to expand)
```

PANIC: unprotected error in call to Lua API (bad light userdata pointer)
make[4]: *** [Makefile:54389: lib/efl/interfaces/efl_text_format.eo.lua] Error 1
make[3]: *** [Makefile:51883: all-recursive] Error 1
make[2]: *** [Makefile:17421: all] Error 2
make[1]: *** [Makefile:2971: all-recursive] Error 1
make: *** [Makefile:2066: all] Error 2
builder for '/nix/store/lv2mndziixx34znw7r1d6vxnvb0pnvds-efl-1.20.7.drv' failed with exit code 2
cannot build derivation '/nix/store/lf7p9fpkvam350wjrapx8xyin71y74yi-terminology-1.2.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lf7p9fpkvam350wjrapx8xyin71y74yi-terminology-1.2.1.drv' failed
```
