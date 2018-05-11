From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Fri, 11 May 2018 14:39:20 +0000
Message-ID: <40189.c388383557@nixpkgs.nixlore.dev>
In-Reply-To: <40189@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#issuecomment-388383557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40189&attempt_id=cb4998bb-6dde-4435-bbb2-c99d9d1a4fe8)

Attempted: python3.pkgs.immutables, python3.pkgs.contextvars

Partial log (click to expand)
```
test_context_var_new_1 (test_basics.ContextTest) ... ok
test_context_var_new_2 (test_basics.ContextTest) ... ok
test_context_var_repr_1 (test_basics.ContextTest) ... ok

----------------------------------------------------------------------
Ran 21 tests in 0.367s

OK
/nix/store/ba6lvyfaxnc4jzlbgp886lm1g3gqw6zg-python3.6-immutables-0.5
/nix/store/dmgpxf4v7bhkhxa96zbk5190z8954syw-python3.6-contextvars-2.2
```
