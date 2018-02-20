From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Tue, 20 Feb 2018 00:51:14 +0000
Message-ID: <35175.c366836926@nixpkgs.nixlore.dev>
In-Reply-To: <35175@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#issuecomment-366836926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35175&attempt_id=39936935-a969-4768-9b50-60ee3460076d)

Partial log (click to expand)
```
wormhole.test.test_cli.PregeneratedCode.test_slow_text
wormhole.test.test_cli.PregeneratedCode.test_text
wormhole.test.test_cli.PregeneratedCode.test_text_subprocess
wormhole.test.test_cli.PregeneratedCode.test_text_tor
-------------------------------------------------------------------------------
Ran 355 tests in 72.673s

PASSED (skips=20, successes=335)
/nix/store/h7pxl15587mna9qwddlxdvxbfmhz2q72-python2.7-magic-wormhole-0.10.5
/nix/store/m0fcb1iv6g0fsd61za3fr2qgc0anqn4k-python3.6-magic-wormhole-0.10.5
```
