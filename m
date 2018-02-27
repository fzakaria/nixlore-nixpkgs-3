From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.magic-wormhole: patch the call to 'locale'
Date: Tue, 27 Feb 2018 13:05:15 +0000
Message-ID: <35388.c368866771@nixpkgs.nixlore.dev>
In-Reply-To: <35388@nixpkgs.nixlore.dev>
References: <35388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35388#issuecomment-368866771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35388&attempt_id=6bbe4500-08e4-4cf4-87c5-aa74a28e8047)

Partial log (click to expand)
```
wormhole.test.test_cli.PregeneratedCode.test_slow_text
wormhole.test.test_cli.PregeneratedCode.test_text
wormhole.test.test_cli.PregeneratedCode.test_text_subprocess
wormhole.test.test_cli.PregeneratedCode.test_text_tor
-------------------------------------------------------------------------------
Ran 355 tests in 36.169s

PASSED (skips=20, successes=335)
/nix/store/sg3ymwyvzbd0b0cw60y9zc7h28s70xjp-python2.7-magic-wormhole-0.10.5
/nix/store/l8kdhy4l7vrvik5k5fmnw0zni1jvapbv-python3.6-magic-wormhole-0.10.5
```
