From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.12.1 -> 0.13.0
Date: Sun, 24 Jun 2018 19:32:27 +0000
Message-ID: <42336.c399781417@nixpkgs.nixlore.dev>
In-Reply-To: <42336@nixpkgs.nixlore.dev>
References: <42336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42336#issuecomment-399781417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42336&attempt_id=2be51fe7-ecc4-4af5-8884-53b684edefc4)

Attempted: streamlink

Partial log (click to expand)
```
TypeError: freeze_time() expected None, a string, date instance, or datetime instance, but got type <class 'function'>.

----------------------------------------------------------------------
Ran 517 tests in 37.284s

FAILED (errors=1, skipped=20)
Test failed: <unittest.runner.TextTestResult run=517 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=517 errors=1 failures=0>
builder for '/nix/store/354il86la0anipfswldfpkx0422dbniy-streamlink-0.13.0.drv' failed with exit code 1
error: build of '/nix/store/354il86la0anipfswldfpkx0422dbniy-streamlink-0.13.0.drv' failed
```
