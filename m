From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dozenal: init at version v12010904
Date: Mon, 20 Aug 2018 10:37:55 +0000
Message-ID: <41989.c414272819@nixpkgs.nixlore.dev>
In-Reply-To: <41989@nixpkgs.nixlore.dev>
References: <41989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41989#issuecomment-414272819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41989&attempt_id=34c8cd74-c3bf-4611-8f5d-567781093b61)

Attempted: hdate, dozenal

Partial log (click to expand)
```
         ^~~~~~~~~
1 warning and 1 error generated.
make[2]: *** [Makefile:409: hdate.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-hdate-1.6.02.drv-0/libhdate-1.6.02/examples/hcal'
make[1]: *** [Makefile:321: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-hdate-1.6.02.drv-0/libhdate-1.6.02/examples'
make: *** [Makefile:440: all-recursive] Error 1
builder for '/nix/store/369waqdi6xwqcfxsp04mj0lsls9sl8kq-hdate-1.6.02.drv' failed with exit code 2
cannot build derivation '/nix/store/6clb12aamszy6v4d3pgr6za88prpz2lj-dozenal-12010904.drv': 1 dependencies couldn't be built
error: build of '/nix/store/369waqdi6xwqcfxsp04mj0lsls9sl8kq-hdate-1.6.02.drv', '/nix/store/6clb12aamszy6v4d3pgr6za88prpz2lj-dozenal-12010904.drv' failed
```
