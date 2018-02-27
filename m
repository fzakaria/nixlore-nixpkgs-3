From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfuse: 3.0 -> 3.2.1
Date: Tue, 27 Feb 2018 05:25:30 +0000
Message-ID: <35759.c368751765@nixpkgs.nixlore.dev>
In-Reply-To: <35759@nixpkgs.nixlore.dev>
References: <35759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35759#issuecomment-368751765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35759&attempt_id=b0a98aee-8fa8-4c7e-9c50-098d4fe8e7ef)

Partial log (click to expand)
```
============================================================================
make[3]: *** [Makefile:838: test-suite.log] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-libconfuse-3.2.1.drv-0/source/tests'
make[2]: *** [Makefile:946: check-TESTS] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-libconfuse-3.2.1.drv-0/source/tests'
make[1]: *** [Makefile:1122: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-libconfuse-3.2.1.drv-0/source/tests'
make: *** [Makefile:519: check-recursive] Error 1
builder for '/nix/store/izm1bf0cl1m62blrinrrg426q7cbs23r-libconfuse-3.2.1.drv' failed with exit code 2
error: build of '/nix/store/izm1bf0cl1m62blrinrrg426q7cbs23r-libconfuse-3.2.1.drv' failed
```
