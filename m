From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 18.1 -> 18.2
Date: Fri, 23 Mar 2018 05:24:21 +0000
Message-ID: <37685.c375548792@nixpkgs.nixlore.dev>
In-Reply-To: <37685@nixpkgs.nixlore.dev>
References: <37685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37685#issuecomment-375548792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37685&attempt_id=c6035a28-3c3b-4f7d-a32f-3fb2ff77e6ba)

Attempted: snd

Partial log (click to expand)
```
make[3]: *** [Makefile:751: test-suite.log] Error 1
make[3]: Leaving directory '/build/gsl-2.4/linalg'
make[2]: *** [Makefile:859: check-TESTS] Error 2
make[2]: Leaving directory '/build/gsl-2.4/linalg'
make[1]: *** [Makefile:930: check-am] Error 2
make[1]: Leaving directory '/build/gsl-2.4/linalg'
make: *** [Makefile:961: check-recursive] Error 1
builder for '/nix/store/p65sz85d0d9aikhiy7fkbk7jrqj0592i-gsl-2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/a05vl7nvl15bmy84qyli86ffrkccrzwq-snd-18.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a05vl7nvl15bmy84qyli86ffrkccrzwq-snd-18.2.drv' failed
```
