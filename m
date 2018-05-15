From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Tue, 15 May 2018 21:32:08 +0000
Message-ID: <39120.c389320320@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-389320320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39120&attempt_id=acecd0bc-c4fe-4d67-83a1-e44e9a881680)

Attempted: python2.pkgs.uproot, python3.pkgs.uproot

Partial log (click to expand)
```
test_irregular_array (tests.test_cache.TestCache) ... ok
test_regular_array (tests.test_cache.TestCache) ... ok
test_strings_array (tests.test_cache.TestCache) ... ok

----------------------------------------------------------------------
Ran 74 tests in 41.814s

OK
/nix/store/h8f1f3vclgm2i3773byd07im6brdw1g4-python2.7-uproot-2.8.23
/nix/store/2an977hpilsm2bh1qvwnh75lqyj1389j-python3.6-uproot-2.8.23
```
