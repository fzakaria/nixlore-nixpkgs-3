From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Thu, 25 Oct 2018 16:31:08 +0000
Message-ID: <49046.c433119237@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-433119237
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=68d991bc-834a-42f4-ab88-9ab9aa6d6086)

Attempted: python27Packages.ColanderAlchemy, python27Packages.colander, python27Packages.deform, python36Packages.ColanderAlchemy, python36Packages.colander, python36Packages.deform

Partial log (click to expand)
```
test_deserialize (deform.tests.test_widget.TestWidget) ... ok
test_handle_error (deform.tests.test_widget.TestWidget) ... ok
test_handle_error_already_has_error (deform.tests.test_widget.TestWidget) ... ok
test_serialize (deform.tests.test_widget.TestWidget) ... ok

----------------------------------------------------------------------
Ran 387 tests in 0.569s

OK
error: build of '/nix/store/5ngab0gz6jzna3mks0rjhp4whc3f1iwi-python2.7-colander-1.5.1.drv', '/nix/store/9nhiplvbwlvclkq4sq3df4y3yym9301h-python2.7-ColanderAlchemy-0.3.3.drv', '/nix/store/imf2d3baj1zvc2q3d1mnfzbpvazr3c68-python2.7-deform-2.0.6.drv' failed
```
