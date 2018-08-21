From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria: 1.33.1 -> 1.34.0
Date: Tue, 21 Aug 2018 18:09:55 +0000
Message-ID: <40698.c414769409@nixpkgs.nixlore.dev>
In-Reply-To: <40698@nixpkgs.nixlore.dev>
References: <40698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40698#issuecomment-414769409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40698&attempt_id=fd957b48-6744-4eef-9247-aa49cbc922a7)

Attempted: aria

Partial log (click to expand)
```
16 errors generated.
make[3]: *** [Makefile:2646: InternalDHKeyExchange.lo] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source/src'
make[2]: *** [Makefile:2682: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source/src'
make[1]: *** [Makefile:554: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source'
make: *** [Makefile:465: all] Error 2
builder for '/nix/store/2d98qj10i0k62pm2zxbv8xdv657w1xan-aria2-1.34.0.drv' failed with exit code 2
error: build of '/nix/store/2d98qj10i0k62pm2zxbv8xdv657w1xan-aria2-1.34.0.drv' failed
```
