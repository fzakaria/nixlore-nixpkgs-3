From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dataclasses: init at 0.5
Date: Wed, 25 Apr 2018 05:37:19 +0000
Message-ID: <39158.c384166211@nixpkgs.nixlore.dev>
In-Reply-To: <39158@nixpkgs.nixlore.dev>
References: <39158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39158#issuecomment-384166211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39158&attempt_id=9c9b3905-1a8a-450e-beb9-aa7523528ad5)

Attempted: python36.pkgs.dataclasses

Partial log (click to expand)
```
test_no_repr (test_dataclasses.TestRepr) ... ok
test_overwriting_repr (test_dataclasses.TestRepr) ... ok
test_repr (test_dataclasses.TestRepr) ... ok
test_derived_added_field (test_dataclasses.TestSlots) ... ok
test_simple (test_dataclasses.TestSlots) ... ok

----------------------------------------------------------------------
Ran 131 tests in 0.099s

OK
```
