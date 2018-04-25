From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dataclasses: init at 0.5
Date: Wed, 25 Apr 2018 05:39:21 +0000
Message-ID: <39158.c384166513@nixpkgs.nixlore.dev>
In-Reply-To: <39158@nixpkgs.nixlore.dev>
References: <39158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39158#issuecomment-384166513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39158&attempt_id=3496671c-c085-4057-9d86-66f82c032eee)

Attempted: python36.pkgs.dataclasses

Partial log (click to expand)
```
test_overwriting_repr (test_dataclasses.TestRepr) ... ok
test_repr (test_dataclasses.TestRepr) ... ok
test_derived_added_field (test_dataclasses.TestSlots) ... ok
test_simple (test_dataclasses.TestSlots) ... ok

----------------------------------------------------------------------
Ran 131 tests in 16.266s

OK
/nix/store/qssr7h4nx1nc14jgf4xqwa3f0n4wdsn9-python3.6-dataclasses-0.5
```
