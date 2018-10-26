From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Fri, 26 Oct 2018 23:54:08 +0000
Message-ID: <49046.c433571939@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-433571939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=1960fc7d-1549-4e30-ac1e-8c77643da72a)

Attempted: python27Packages.ColanderAlchemy, python27Packages.colander, python27Packages.deform, python36Packages.ColanderAlchemy, python36Packages.colander, python36Packages.deform

Partial log (click to expand)
```
test_widget_uses_schema_widget (deform.tests.test_field.TestField) ... ok
test_render (deform.tests.test_exception.TestValidationFailure) ... ok
test___get__noinst (deform.tests.test_decorator.TestReify) ... ok
test___get__withinst (deform.tests.test_decorator.TestReify) ... ok
test_it (deform.tests.test_api.TestAPI) ... ok

----------------------------------------------------------------------
Ran 387 tests in 1.482s

OK
```
