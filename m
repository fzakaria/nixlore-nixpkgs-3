From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Tue, 20 Nov 2018 13:51:33 +0000
Message-ID: <50834.c440280162@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-440280162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=adc7b4a4-0be5-4123-9b01-39b03864e3cd)

Attempted: pyCA

Partial log (click to expand)
```
test_help (tests.test_main.TestPycaMain) ... ok
test_run (tests.test_main.TestPycaMain) ... ok
test_sigterm (tests.test_main.TestPycaMain) ... ok
test_check (tests.test_config.TestPycaConfig) ... ok

----------------------------------------------------------------------
Ran 33 tests in 4.608s

OK
/nix/store/b348djhpc8v0brjc99x3064zgnkwiv1x-pyCA-2.1
```
