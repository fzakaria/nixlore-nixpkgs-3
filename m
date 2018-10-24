From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.txtorcon: 18.0.2 -> 18.3.0
Date: Wed, 24 Oct 2018 04:09:03 +0000
Message-ID: <48934.c432505819@nixpkgs.nixlore.dev>
In-Reply-To: <48934@nixpkgs.nixlore.dev>
References: <48934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48934#issuecomment-432505819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48934&attempt_id=cb15cb6d-9abf-4ab1-a198-29ba002e7f86)

Attempted: python36Packages.txtorcon

Partial log (click to expand)
```
    " been resolved to '{}'".format(hsdir, abs_hsdir)

test/test_torstate.py::StateTests::test_build_circuit_failure
  /build/txtorcon-18.3.0/txtorcon/torstate.py:574: RuntimeWarning: Circuit doesn't start with a guard: [<test.test_torstate.StateTests.test_build_circuit_failure.<locals>.FakeRouter object at 0xffffbc3062e8>, <test.test_torstate.StateTests.test_build_circuit_failure.<locals>.FakeRouter object at 0xffffbc3060b8>, <test.test_torstate.StateTests.test_build_circuit_failure.<locals>.FakeRouter object at 0xffffbc306198>]
    RuntimeWarning

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============== 627 passed, 1 skipped, 18 warnings in 5.70 seconds ==============
pytestcachePhase
/nix/store/4zldfa9fx9rlxbjagps4qnf51a1q97ji-python3.6-txtorcon-18.3.0
```
