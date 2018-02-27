From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.magic-wormhole: patch the call to 'locale'
Date: Tue, 27 Feb 2018 10:11:23 +0000
Message-ID: <35388.c368818435@nixpkgs.nixlore.dev>
In-Reply-To: <35388@nixpkgs.nixlore.dev>
References: <35388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35388#issuecomment-368818435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35388&attempt_id=d7bfc9af-0b6c-4442-b54b-766bf1a6b3d8)

Partial log (click to expand)
```
wormhole.test.test_cli.PregeneratedCode.test_slow_text
wormhole.test.test_cli.PregeneratedCode.test_text
wormhole.test.test_cli.PregeneratedCode.test_text_subprocess
wormhole.test.test_cli.PregeneratedCode.test_text_tor
-------------------------------------------------------------------------------
Ran 355 tests in 17.447s

PASSED (skips=20, successes=335)
/nix/store/541hpvpmq9rjrlivy2i02kmw9njfk2ss-python2.7-magic-wormhole-0.10.5
/nix/store/ksg1w1qf3b21ggjlhlankh6aixqd4vn8-python3.6-magic-wormhole-0.10.5
```
