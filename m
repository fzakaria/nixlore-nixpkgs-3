From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 26 Nov 2018 13:39:52 +0000
Message-ID: <44086.c441642090@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-441642090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44086&attempt_id=029183f0-f659-42c8-9bfc-77846a7a7d35)

Attempted: paperless

Partial log (click to expand)
```
SKIP [1] tests/tests_libtesseract.py:212: unconditional skip
SKIP [1] tests/tests_tesseract.py:66: unconditional skip
SKIP [1] tests/tests_tesseract.py:69: unconditional skip
SKIP [1] tests/tests_tesseract.py:188: unconditional skip

==================== 53 passed, 15 skipped in 30.40 seconds ====================
pytestcachePhase
cannot build derivation '/nix/store/n9mx6kjx675fdrz254a0r59dsdm55jms-python3-3.7.1-env.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/38x4s5z4myhr5c1k7q2i5qf29vmfyjqf-paperless-2.6.0-pre.drv': 1 dependencies couldn't be built
error: build of '/nix/store/38x4s5z4myhr5c1k7q2i5qf29vmfyjqf-paperless-2.6.0-pre.drv' failed
```
