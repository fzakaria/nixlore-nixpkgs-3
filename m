From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.txtorcon: 18.0.2 -> 18.3.0
Date: Wed, 24 Oct 2018 04:09:10 +0000
Message-ID: <48934.c432505842@nixpkgs.nixlore.dev>
In-Reply-To: <48934@nixpkgs.nixlore.dev>
References: <48934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48934#issuecomment-432505842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48934&attempt_id=81c0d295-b7e4-408c-beec-e74681125744)

Attempted: python36Packages.txtorcon

Partial log (click to expand)
```
    " been resolved to '{}'".format(hsdir, abs_hsdir)

test/test_torstate.py::StateTests::test_build_circuit_failure
  /build/txtorcon-18.3.0/txtorcon/torstate.py:574: RuntimeWarning: Circuit doesn't start with a guard: [<test.test_torstate.StateTests.test_build_circuit_failure.<locals>.FakeRouter object at 0x7fffee0736d8>, <test.test_torstate.StateTests.test_build_circuit_failure.<locals>.FakeRouter object at 0x7fffee0737b8>, <test.test_torstate.StateTests.test_build_circuit_failure.<locals>.FakeRouter object at 0x7fffee0738d0>]
    RuntimeWarning

-- Docs: https://docs.pytest.org/en/latest/warnings.html
============== 627 passed, 1 skipped, 18 warnings in 4.16 seconds ==============
pytestcachePhase
/nix/store/1jlmrvqzhs71zqn50kwqfps3y8yzcdph-python3.6-txtorcon-18.3.0
```
