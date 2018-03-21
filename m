From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: fix build on darwin
Date: Wed, 21 Mar 2018 16:45:19 +0000
Message-ID: <36992.c375012304@nixpkgs.nixlore.dev>
In-Reply-To: <36992@nixpkgs.nixlore.dev>
References: <36992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36992#issuecomment-375012304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36992&attempt_id=03a5b3e0-6347-4f9c-b202-cf4ec69d0f9c)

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
builder for '/nix/store/b2hahhgpyvqnxy87rrncasx250ypdhjd-profanity-0.5.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/b2hahhgpyvqnxy87rrncasx250ypdhjd-profanity-0.5.1.drv' failed
```
