From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pythonPackages.immutables, pythonPackages.contextvars
Date: Fri, 11 May 2018 14:40:08 +0000
Message-ID: <40189.c388383806@nixpkgs.nixlore.dev>
In-Reply-To: <40189@nixpkgs.nixlore.dev>
References: <40189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40189#issuecomment-388383806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40189&attempt_id=292646a5-395e-41ed-88c6-d3d5514bdacb)

Attempted: python3.pkgs.immutables, python3.pkgs.contextvars

Partial log (click to expand)
```
test_context_var_new_1 (test_basics.ContextTest) ... ok
test_context_var_new_2 (test_basics.ContextTest) ... ok
test_context_var_repr_1 (test_basics.ContextTest) ... ok

----------------------------------------------------------------------
Ran 21 tests in 0.354s

OK
/nix/store/bgqb5xb3fzja8hw7sxp3xi65cgjjcz9s-python3.6-immutables-0.5
/nix/store/w6js1jzdszyqaxbvvdkdjlsls31fkx9n-python3.6-contextvars-2.2
```
