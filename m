From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racket: on darwin, use libiconv
Date: Fri, 16 Nov 2018 14:15:44 +0000
Message-ID: <35429.c439405842@nixpkgs.nixlore.dev>
In-Reply-To: <35429@nixpkgs.nixlore.dev>
References: <35429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35429#issuecomment-439405842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35429&attempt_id=f606ffd4-a304-4072-8a13-028998a0b60f)

Attempted: racket, racket-minimal

Partial log (click to expand)
```
raco setup:      for-loop
raco setup:      [repeats 1 more time]
raco setup:      run-module-instance!125
raco setup:      ...
raco setup:
make[1]: *** [Makefile:177: install-3m] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-racket-7.1.drv-0/racket-7.1/src/build'
make: *** [Makefile:103: install] Error 2
builder for '/nix/store/fx0j7dqisr8yjv0kzdwnhhf4fx5dbc3g-racket-7.1.drv' failed with exit code 2
error: build of '/nix/store/fx0j7dqisr8yjv0kzdwnhhf4fx5dbc3g-racket-7.1.drv' failed
```
