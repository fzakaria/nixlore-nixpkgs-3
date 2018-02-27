From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Tue, 27 Feb 2018 01:13:09 +0000
Message-ID: <35175.c368710892@nixpkgs.nixlore.dev>
In-Reply-To: <35175@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#issuecomment-368710892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35175&attempt_id=dfe4aab0-e0e3-44c4-88e6-109ea4983faf)

Partial log (click to expand)
```
wormhole.test.test_cli.PregeneratedCode.test_slow_text
wormhole.test.test_cli.PregeneratedCode.test_text
wormhole.test.test_cli.PregeneratedCode.test_text_subprocess
wormhole.test.test_cli.PregeneratedCode.test_text_tor
-------------------------------------------------------------------------------
Ran 355 tests in 45.889s

PASSED (skips=20, successes=335)
/nix/store/n9fx2csyi3yz7xfhvrl6k0vz4s5rrn1h-python2.7-magic-wormhole-0.10.5
/nix/store/n0cnsz9wmc90ssk3gf6vxj6hvf7c72dj-python3.6-magic-wormhole-0.10.5
```
