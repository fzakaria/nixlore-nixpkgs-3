From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminology: 1.1.1 -> 1.2.0
Date: Thu, 03 May 2018 14:54:20 +0000
Message-ID: <39898.c386323808@nixpkgs.nixlore.dev>
In-Reply-To: <39898@nixpkgs.nixlore.dev>
References: <39898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39898#issuecomment-386323808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39898&attempt_id=b2a16283-763a-496a-a61b-9df18367bbc1)

Attempted: enlightenment.terminology

Partial log (click to expand)
```

PANIC: unprotected error in call to Lua API (bad light userdata pointer)
make[4]: *** [Makefile:54389: lib/efl/interfaces/efl_gfx_gradient.eo.lua] Error 1
make[3]: *** [Makefile:51883: all-recursive] Error 1
make[2]: *** [Makefile:17421: all] Error 2
make[1]: *** [Makefile:2971: all-recursive] Error 1
make: *** [Makefile:2066: all] Error 2
builder for '/nix/store/mldglk7ig5x3ch8wrj6p62qghn1494fm-efl-1.20.7.drv' failed with exit code 2
cannot build derivation '/nix/store/whwqlbgb29jrcxv7vxbpdsjhlv4y92kg-terminology-1.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/whwqlbgb29jrcxv7vxbpdsjhlv4y92kg-terminology-1.2.0.drv' failed
```
