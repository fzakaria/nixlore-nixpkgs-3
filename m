From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: 0.9.3 -> 0.9.4
Date: Wed, 28 Feb 2018 18:34:44 +0000
Message-ID: <36114.c369337497@nixpkgs.nixlore.dev>
In-Reply-To: <36114@nixpkgs.nixlore.dev>
References: <36114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36114#issuecomment-369337497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36114&attempt_id=385cb1b0-ae5b-46f9-b6f0-15b6c5e772a3)

Partial log (click to expand)
```
tests/conftest.py .                                                      [  0%]
tests/test_config.py ....................                                [ 15%]
tests/test_diceware.py ....................................              [ 42%]
tests/test_logger.py .....                                               [ 45%]
tests/test_random_sources.py ...................................         [ 71%]
tests/test_wordlist.py ......................................            [100%]

============================== 2 tests deselected ==============================
================== 135 passed, 2 deselected in 19.90 seconds ===================
/nix/store/cj35c5sfwdvaj8zpvij3y534ckn9s1ag-diceware-0.9.4
```
