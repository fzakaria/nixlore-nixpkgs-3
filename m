From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Fri, 26 Oct 2018 23:53:52 +0000
Message-ID: <49046.c433571917@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-433571917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=2051d0a7-41c5-4bb3-b068-ab39681bf5d4)

Attempted: python27Packages.ColanderAlchemy, python27Packages.colander, python27Packages.deform, python36Packages.ColanderAlchemy, python36Packages.colander, python36Packages.deform

Partial log (click to expand)
```
test_ctor (deform.tests.test_widget.TestWidget) ... ok
test_deserialize (deform.tests.test_widget.TestWidget) ... ok
test_handle_error (deform.tests.test_widget.TestWidget) ... ok
test_handle_error_already_has_error (deform.tests.test_widget.TestWidget) ... ok
test_serialize (deform.tests.test_widget.TestWidget) ... ok

----------------------------------------------------------------------
Ran 387 tests in 3.979s

OK
```
