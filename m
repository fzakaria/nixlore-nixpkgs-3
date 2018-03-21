From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Wed, 21 Mar 2018 16:45:29 +0000
Message-ID: <36992.c375012361@nixpkgs.nixlore.dev>
In-Reply-To: <36992@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#issuecomment-375012361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36992&attempt_id=59e65976-8072-4fc5-83b3-0da89a2edaf3)

Attempted: profanity

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:3538: test-suite.log] Error 1
make[3]: Leaving directory '/build/source'
make[2]: *** [Makefile:3646: check-TESTS] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:3860: check-am] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:3862: check] Error 2
builder for '/nix/store/c01xsvv6xrj4ac97i32pajzgq00f7snb-profanity-0.5.1.drv' failed with exit code 2
error: build of '/nix/store/c01xsvv6xrj4ac97i32pajzgq00f7snb-profanity-0.5.1.drv' failed
```
