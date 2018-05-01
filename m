From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 19:08:18 +0000
Message-ID: <39790.c385760058@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385760058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=dffae1a0-ba08-400b-a60d-632e3230da9e)

Attempted: mailutils

Partial log (click to expand)
```
make[4]: Leaving directory '/build/mailutils-3.4/mh/tests'
make[3]: *** [Makefile:1222: check-am] Error 2
make[3]: Leaving directory '/build/mailutils-3.4/mh/tests'
make[2]: *** [Makefile:1641: check-recursive] Error 1
make[2]: Leaving directory '/build/mailutils-3.4/mh'
make[1]: *** [Makefile:1793: check] Error 2
make[1]: Leaving directory '/build/mailutils-3.4/mh'
make: *** [Makefile:1173: check-recursive] Error 1
builder for '/nix/store/y0nnd58s1i4q8iyv3cb2xz5vw9m1m6bq-mailutils-3.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/y0nnd58s1i4q8iyv3cb2xz5vw9m1m6bq-mailutils-3.4.drv' failed
```
