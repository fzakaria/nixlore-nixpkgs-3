From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polygraph: 4.11.0 -> 4.12.0
Date: Wed, 08 Aug 2018 12:00:06 +0000
Message-ID: <44712.c411380911@nixpkgs.nixlore.dev>
In-Reply-To: <44712@nixpkgs.nixlore.dev>
References: <44712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44712#issuecomment-411380911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44712&attempt_id=0a6accb6-a26c-40cb-998a-96f9adafc594)

Attempted: polygraph

Partial log (click to expand)
```
make[3]: *** [Makefile:663: StatCycle.o] Error 1
make[3]: Leaving directory '/build/polygraph-4.12.0/src/runtime'
make[2]: *** [Makefile:421: all-recursive] Error 1
make[2]: Leaving directory '/build/polygraph-4.12.0/src'
make[1]: *** [Makefile:359: all] Error 2
make[1]: Leaving directory '/build/polygraph-4.12.0/src'
make: *** [Makefile:521: all-recursive] Error 1
builder for '/nix/store/l742c19d1cqpljlkl26qa8h85qxpsfy4-polygraph-4.12.0.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
error: build of '/nix/store/l742c19d1cqpljlkl26qa8h85qxpsfy4-polygraph-4.12.0.drv' failed
```
