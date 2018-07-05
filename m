From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.50 -> 0.1.52
Date: Thu, 05 Jul 2018 07:58:52 +0000
Message-ID: <43058.c402638077@nixpkgs.nixlore.dev>
In-Reply-To: <43058@nixpkgs.nixlore.dev>
References: <43058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43058#issuecomment-402638077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43058&attempt_id=772afde6-3ea1-4e77-aaef-e1720c721b42)

Attempted: gimp

Partial log (click to expand)
```
make[4]: Leaving directory '/build/gimp-2.10.2/app/tests'
make[3]: *** [Makefile:1361: check-recursive] Error 1
make[3]: Leaving directory '/build/gimp-2.10.2/app/tests'
make[2]: *** [Makefile:1233: check-recursive] Error 1
make[2]: Leaving directory '/build/gimp-2.10.2/app'
make[1]: *** [Makefile:850: check-recursive] Error 1
make[1]: Leaving directory '/build/gimp-2.10.2'
make: *** [Makefile:1143: check] Error 2
builder for '/nix/store/zrfd673jnq64ynxrsrbg0csa3g26i988-gimp-2.10.2.drv' failed with exit code 2
error: build of '/nix/store/zrfd673jnq64ynxrsrbg0csa3g26i988-gimp-2.10.2.drv' failed
```
