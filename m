From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.deap: init at 1.2.2
Date: Mon, 11 Jun 2018 15:59:27 +0000
Message-ID: <41839.c396294777@nixpkgs.nixlore.dev>
In-Reply-To: <41839@nixpkgs.nixlore.dev>
References: <41839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41839#issuecomment-396294777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41839&attempt_id=5283f1d8-1b45-482a-a69e-4f0da2c62d2f)

Attempted: python2.pkgs.deap, python3.pkgs.deap

Partial log (click to expand)
```
test_pickle_tree_ephemeral (deap.tests.test_pickle.Pickling) ... ok
test_pickle_tree_input (deap.tests.test_pickle.Pickling) ... ok
test_pickle_tree_term (deap.tests.test_pickle.Pickling) ... ok

----------------------------------------------------------------------
Ran 23 tests in 1.251s

OK
/nix/store/z03d952v2pdr6lnph964828gwy6h3xzw-python2.7-deap-1.2.2
/nix/store/1jgbmfg693gqf6glsj446yy9pzmwk787-python3.6-deap-1.2.2
```
