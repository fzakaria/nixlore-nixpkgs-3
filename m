From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: 0.9.3 -> 0.9.4
Date: Wed, 28 Feb 2018 11:23:33 +0000
Message-ID: <36114.c369209910@nixpkgs.nixlore.dev>
In-Reply-To: <36114@nixpkgs.nixlore.dev>
References: <36114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36114#issuecomment-369209910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36114&attempt_id=e9f7e84e-c941-4438-9606-84f452979978)

Partial log (click to expand)
```
tests/conftest.py .                                                      [  0%]
tests/test_config.py ....................                                [ 15%]
tests/test_diceware.py ....................................              [ 42%]
tests/test_logger.py .....                                               [ 45%]
tests/test_random_sources.py ...................................         [ 71%]
tests/test_wordlist.py ......................................            [100%]

============================== 2 tests deselected ==============================
=================== 135 passed, 2 deselected in 1.31 seconds ===================
/nix/store/xha8rkngkwnlwi8y891xw3z07vzrgysf-diceware-0.9.4
```
