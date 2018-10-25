From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Thu, 25 Oct 2018 16:34:44 +0000
Message-ID: <49046.c433120485@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-433120485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=d95b84f0-c64c-4f6d-8135-f800954af6a8)

Attempted: python27Packages.ColanderAlchemy, python27Packages.colander, python27Packages.deform, python36Packages.ColanderAlchemy, python36Packages.colander, python36Packages.deform

Partial log (click to expand)
```
test_validate (deform.tests.test_functional.TestFunctional) ... ok
test_widget_deserialize (deform.tests.test_functional.TestFunctional) ... ok
test_int_on_radio_widget (deform.tests.test_functional.TestSchemas) ... ok
test_all_empty_funcs (deform.tests.test_interfaces.TestFileUploadTempStore) ... ok

----------------------------------------------------------------------
Ran 387 tests in 1.018s

OK
error: build of '/nix/store/2h0jgm8hic2g9n7w4dz5d9infklzlmms-python2.7-ColanderAlchemy-0.3.3.drv', '/nix/store/j7pp9pfk4zyyi0k2fvd7wqn6f4bsp0w2-python2.7-deform-2.0.6.drv', '/nix/store/jx24m8f0fdgmbd6p6jlqfkapn3873ah7-python2.7-colander-1.5.1.drv' failed
```
