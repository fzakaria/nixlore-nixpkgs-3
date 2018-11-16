From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elfutils: 0.174 -> 0.175, clean a bit, fix and enable tests and hardening
Date: Fri, 16 Nov 2018 14:55:19 +0000
Message-ID: <50456.c439417891@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456#issuecomment-439417891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50456&attempt_id=17b17d70-a35e-4dca-8491-fdfa4faff0e8)

Attempted: elfutils

Partial log (click to expand)
```
============================================================================
See tests/test-suite.log
Please report to https://sourceware.org/bugzilla
============================================================================
make[3]: *** [Makefile:2268: test-suite.log] Error 1
make[2]: *** [Makefile:2376: check-TESTS] Error 2
make[1]: *** [Makefile:3871: check-am] Error 2
make: *** [Makefile:486: check-recursive] Error 1
builder for '/nix/store/q64360nsx3drf4nnfazkrfbqj9h4yvd9-elfutils-0.175.drv' failed with exit code 2
error: build of '/nix/store/q64360nsx3drf4nnfazkrfbqj9h4yvd9-elfutils-0.175.drv' failed
```
