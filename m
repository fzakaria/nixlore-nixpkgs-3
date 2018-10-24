From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.colander: 1.4 -> 1.5.1
Date: Wed, 24 Oct 2018 16:55:51 +0000
Message-ID: <49046.c432740103@nixpkgs.nixlore.dev>
In-Reply-To: <49046@nixpkgs.nixlore.dev>
References: <49046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49046#issuecomment-432740103
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49046&attempt_id=e1999822-275a-4c00-a90c-2de0f46aab9d)

Attempted: python36Packages.colander

Partial log (click to expand)
```
test_pickling (colander.tests.test_colander.Test_null) ... ok
test___repr__ (colander.tests.test_colander.Test_required) ... ok
test_pickling (colander.tests.test_colander.Test_required) ... ok
test_it_failure (colander.tests.test_colander.Test_url_validator) ... ok
test_it_success (colander.tests.test_colander.Test_url_validator) ... ok

----------------------------------------------------------------------
Ran 452 tests in 0.131s

OK
```
