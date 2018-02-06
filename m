From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Tue, 06 Feb 2018 01:50:16 +0000
Message-ID: <34576.c363283627@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-363283627
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this with both gcc and clang:
```
raco setup: --- summary of errors ---
raco setup: error: during building docs for <pkgs>/racket-doc/scribblings/reference/reference.scrbl
raco setup:   examples: exception raised in example
raco setup:     error: "bytes-convert: contract violation\n  expected: bytes-converter?\n  given: #f\n  argument position: 1st\n  other arguments...:\n   #\"ABCD\""
make[1]: *** [Makefile:178: install-3m] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-racket-6.12.drv-4/racket-6.12/src/build'
```
