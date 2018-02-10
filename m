From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dlang update
Date: Sat, 10 Feb 2018 14:43:27 +0000
Message-ID: <34812.c364659750@nixpkgs.nixlore.dev>
In-Reply-To: <34812@nixpkgs.nixlore.dev>
References: <34812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34812#issuecomment-364659750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34812&attempt_id=d95c317e-2796-4826-bc1a-a10c76a39c8a)

Partial log (click to expand)
```
make: *** [Makefile:249: test_results/d_do_test] Error 255
make: Leaving directory '/private/tmp/nix-build-dmdBuild-2.078.2.drv-0/dmd/test'
builder for '/nix/store/07dm1gmiy51k7r5id8r681m4nxk4sxi8-dmdBuild-2.078.2.drv' failed with exit code 2
cannot build derivation '/nix/store/7fij91y5p2m3gp56dd4cqy0x6cqig6rh-phobosUnittests-2.078.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/66ima20ch9b0ynwffz9jv4m53rqg6bbr-dmd-2.078.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qki04q15cgyhfk71w5z02syphisclzv7-dtools-2.078.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vf5sgkjh5rwzpsy41x1zpa3mg27d72ch-dubBuild-1.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k5y60djki5lca5qvds8ch0cc4lwcdvqn-dubUnittests-1.7.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mmr4jic919nkvcbbv99fv2fr2kbkp9zp-dub-1.7.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/66ima20ch9b0ynwffz9jv4m53rqg6bbr-dmd-2.078.2.drv', '/nix/store/mmr4jic919nkvcbbv99fv2fr2kbkp9zp-dub-1.7.2.drv', '/nix/store/qki04q15cgyhfk71w5z02syphisclzv7-dtools-2.078.2.drv' failed
```
