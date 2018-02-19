From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 23:43:35 +0000
Message-ID: <35175.c366828229@nixpkgs.nixlore.dev>
In-Reply-To: <35175@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#issuecomment-366828229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35175&attempt_id=168ee7e5-52a5-43de-a03c-59872cc4ca85)

Partial log (click to expand)
```
wormhole.test.test_cli.PregeneratedCode.test_slow_text
wormhole.test.test_cli.PregeneratedCode.test_text
wormhole.test.test_cli.PregeneratedCode.test_text_subprocess
wormhole.test.test_cli.PregeneratedCode.test_text_tor
-------------------------------------------------------------------------------
Ran 355 tests in 28.345s

PASSED (skips=20, successes=335)
/nix/store/2r702zqgchn7fprfx95vb5144h6c6625-python2.7-magic-wormhole-0.10.5
/nix/store/h52alg3shyv9qsmcywdfb9rb99a3zcs3-python3.6-magic-wormhole-0.10.5
```
