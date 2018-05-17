From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria: 1.33.1 -> 1.34.0
Date: Thu, 17 May 2018 19:48:40 +0000
Message-ID: <40698.c389987427@nixpkgs.nixlore.dev>
In-Reply-To: <40698@nixpkgs.nixlore.dev>
References: <40698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40698#issuecomment-389987427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40698&attempt_id=736a587c-af59-4a19-adf4-60a303c0e392)

Attempted: aria

Partial log (click to expand)
```
make[3]: *** [Makefile:2646: InternalDHKeyExchange.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source/src'
make[2]: *** [Makefile:2682: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source/src'
make[1]: *** [Makefile:554: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source'
make: *** [Makefile:465: all] Error 2
builder for '/nix/store/pczcqzfq0ikriwhqbsph0yqxhykayqam-aria2-1.34.0.drv' failed with exit code 2
error: build of '/nix/store/pczcqzfq0ikriwhqbsph0yqxhykayqam-aria2-1.34.0.drv' failed
```
