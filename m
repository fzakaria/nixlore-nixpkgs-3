From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Tue, 27 Feb 2018 02:27:52 +0000
Message-ID: <35175.c368724982@nixpkgs.nixlore.dev>
In-Reply-To: <35175@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#issuecomment-368724982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35175&attempt_id=797f9823-a493-473a-bef6-f1aa7cea6c64)

Partial log (click to expand)
```
wormhole.test.test_cli.PregeneratedCode.test_slow_text
wormhole.test.test_cli.PregeneratedCode.test_text
wormhole.test.test_cli.PregeneratedCode.test_text_subprocess
wormhole.test.test_cli.PregeneratedCode.test_text_tor
-------------------------------------------------------------------------------
Ran 355 tests in 19.709s

PASSED (skips=20, successes=335)
/nix/store/nwfcj3hd53a0p5sj33k70y9bvvy12prr-python2.7-magic-wormhole-0.10.5
/nix/store/wvbi7yzljcaygb5bhzy4zl2bidrzs4i5-python3.6-magic-wormhole-0.10.5
```
