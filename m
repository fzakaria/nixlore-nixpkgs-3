From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.deap: init at 1.2.2
Date: Mon, 11 Jun 2018 16:03:49 +0000
Message-ID: <41839.c396296251@nixpkgs.nixlore.dev>
In-Reply-To: <41839@nixpkgs.nixlore.dev>
References: <41839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41839#issuecomment-396296251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41839&attempt_id=5c8ffb82-12e3-48f9-a992-1794e186f7e1)

Attempted: python2.pkgs.deap, python3.pkgs.deap

Partial log (click to expand)
```
test_pickle_tree_ephemeral (deap.tests.test_pickle.Pickling) ... ok
test_pickle_tree_input (deap.tests.test_pickle.Pickling) ... ok
test_pickle_tree_term (deap.tests.test_pickle.Pickling) ... ok

----------------------------------------------------------------------
Ran 23 tests in 5.724s

OK
/nix/store/kvjhla4rnpxqp6c59hxw99v9flbhqyh8-python2.7-deap-1.2.2
/nix/store/nv7ycd3qasrjb89b787mgl0fv0a924cc-python3.6-deap-1.2.2
```
