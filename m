From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Thu, 26 Apr 2018 18:48:57 +0000
Message-ID: <37762.c384751114@nixpkgs.nixlore.dev>
In-Reply-To: <37762@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#issuecomment-384751114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37762&attempt_id=b15fb71b-6ac1-443f-b50b-8da0d6aabe45)

Attempted: python2.pkgs.hdbscan, python3.pkgs.hdbscan

Partial log (click to expand)
```
hdbscan.tests.test_rsl.test_rsl_high_dimensional ... ok
hdbscan.tests.test_rsl.test_rsl_badargs ... ok
hdbscan.tests.test_rsl.test_rsl_is_sklearn_estimator ... ok

----------------------------------------------------------------------
Ran 40 tests in 8.006s

OK (skipped=5)
/nix/store/0y8icid2x4nh0imqrgpgf4bwj7kh24kc-python2.7-hdbscan-0.8.12
/nix/store/l473knp8nym3ywhi2zyrqbgcx60zmsmz-python3.6-hdbscan-0.8.12
```
