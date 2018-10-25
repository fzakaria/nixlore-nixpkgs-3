From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Thu, 25 Oct 2018 16:29:45 +0000
Message-ID: <49046.c433118763@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-433118763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=87f1b8e1-60d0-47dd-b000-d072a94386e2)

Attempted: python27Packages.ColanderAlchemy, python27Packages.colander, python27Packages.deform, python36Packages.ColanderAlchemy, python36Packages.colander, python36Packages.deform

Partial log (click to expand)
```
test_render (deform.tests.test_exception.TestValidationFailure) ... ok
test___get__noinst (deform.tests.test_decorator.TestReify) ... ok
test___get__withinst (deform.tests.test_decorator.TestReify) ... ok
test_it (deform.tests.test_api.TestAPI) ... ok

----------------------------------------------------------------------
Ran 387 tests in 1.477s

OK
error: build of '/nix/store/454p49fmnn157pls0hplvc6x184ih9z2-python2.7-ColanderAlchemy-0.3.3.drv', '/nix/store/afdz8mf2m04lglhcn6av46gh7bskx2y0-python2.7-colander-1.5.1.drv', '/nix/store/qf5s0dhdyqgkmwqrx7zka398k8w2i9cg-python2.7-deform-2.0.6.drv' failed
```
