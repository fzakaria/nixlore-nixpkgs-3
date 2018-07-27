From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: split outputs and run tests
Date: Fri, 27 Jul 2018 21:16:27 +0000
Message-ID: <44166.c408540901@nixpkgs.nixlore.dev>
In-Reply-To: <44166@nixpkgs.nixlore.dev>
References: <44166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44166#issuecomment-408540901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44166&attempt_id=38693d94-aa5a-4a3b-95a4-a069f7118d11)

Attempted: jq

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:1082: test-suite.log] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-jq-1.5.drv-0/jq-1.5'
make[2]: *** [Makefile:1190: check-TESTS] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-jq-1.5.drv-0/jq-1.5'
make[1]: *** [Makefile:1417: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-jq-1.5.drv-0/jq-1.5'
make: *** [Makefile:1419: check] Error 2
builder for '/nix/store/slshlfl0bfbrhqwbb2fwcwvpzcpyc21w-jq-1.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/slshlfl0bfbrhqwbb2fwcwvpzcpyc21w-jq-1.5.drv' failed
```
