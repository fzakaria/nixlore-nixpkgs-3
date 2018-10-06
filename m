From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: 18.6b4 -> 18.9b0
Date: Sat, 06 Oct 2018 13:10:27 +0000
Message-ID: <47914.c427572520@nixpkgs.nixlore.dev>
In-Reply-To: <47914@nixpkgs.nixlore.dev>
References: <47914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47914#issuecomment-427572520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47914&attempt_id=cadf3127-2e3f-431e-a5c9-0b4dfda684e5)

Attempted: python36Packages.black, python36Packages.pyls-black

Partial log (click to expand)
```
E                  return True
E              last_call()
E              # standalone comment at ENDMARKER
E            : Expected diff isn't equal to the actual. If you made changes to expression.py and this is an anticipated difference, overwrite tests/expression.diff with /private/tmp/nix-build-python3.6-black-18.9b0.drv-0/blk_v2fryyev.log

tests/test_black.py:294: AssertionError
======== 1 failed, 73 passed, 12 skipped, 2 deselected in 12.76 seconds ========
builder for '/nix/store/vp45ifcz0gfb7mm2wfjcnaiajypk3kgv-python3.6-black-18.9b0.drv' failed with exit code 1
cannot build derivation '/nix/store/17505rzqc0bb82m6vl2gjcjpn3ch1z41-python3.6-pyls-black-0.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/17505rzqc0bb82m6vl2gjcjpn3ch1z41-python3.6-pyls-black-0.2.1.drv', '/nix/store/vp45ifcz0gfb7mm2wfjcnaiajypk3kgv-python3.6-black-18.9b0.drv' failed
```
