From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Sun, 29 Apr 2018 17:55:05 +0000
Message-ID: <37762.c385269067@nixpkgs.nixlore.dev>
In-Reply-To: <37762@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#issuecomment-385269067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37762&attempt_id=19da6910-d15e-48e7-bd11-afe87847cd44)

Attempted: python2.pkgs.hdbscan, python3.pkgs.hdbscan

Partial log (click to expand)
```
hdbscan.tests.test_rsl.test_rsl_high_dimensional ... ok
hdbscan.tests.test_rsl.test_rsl_badargs ... ok
hdbscan.tests.test_rsl.test_rsl_is_sklearn_estimator ... ok

----------------------------------------------------------------------
Ran 40 tests in 4.821s

OK (skipped=5)
/nix/store/8lga7r4pclf96v863hnbpqcgaxcb6fzf-python2.7-hdbscan-0.8.12
/nix/store/jhcwhfcrzxvh9dfncanzyjj35xk6s6mm-python3.6-hdbscan-0.8.12
```
