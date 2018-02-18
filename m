From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dar: 2.5.9 -> 2.5.14
Date: Sun, 18 Feb 2018 20:48:48 +0000
Message-ID: <35122.c366546424@nixpkgs.nixlore.dev>
In-Reply-To: <35122@nixpkgs.nixlore.dev>
References: <35122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35122#issuecomment-366546424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35122&attempt_id=776d2211-bc9e-43c4-95bd-356a8a7e40a0)

Partial log (click to expand)
```
make[3]: *** [Makefile:528: dar_split] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/private/tmp/nix-build-dar-2.5.14.drv-0/dar-2.5.14/src/dar_suite'
make[2]: *** [Makefile:378: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-dar-2.5.14.drv-0/dar-2.5.14/src'
make[1]: *** [Makefile:423: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-dar-2.5.14.drv-0/dar-2.5.14'
make: *** [Makefile:354: all] Error 2
builder for '/nix/store/ifhnks62if5yagwzf3mimhigw1jdwrf2-dar-2.5.14.drv' failed with exit code 2
error: build of '/nix/store/ifhnks62if5yagwzf3mimhigw1jdwrf2-dar-2.5.14.drv' failed
```
