From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pybrowserid: move expression and 0.9.2 -> 0.14.0
Date: Sat, 30 Jun 2018 12:49:29 +0000
Message-ID: <42814.c401539246@nixpkgs.nixlore.dev>
In-Reply-To: <42814@nixpkgs.nixlore.dev>
References: <42814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42814#issuecomment-401539246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42814&attempt_id=51c312a7-f32d-4621-91d3-e62447aea7c7)

Attempted: python27Packages.pybrowserid, python36Packages.pybrowserid

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.syncserver

Partial log (click to expand)
```
test_verification_of_oldstyle_dummy_assertion (browserid.tests.test_verifiers.TestWorkerPoolVerifier) ... ok
test_verification_of_untrusted_issuer (browserid.tests.test_verifiers.TestWorkerPoolVerifier) ... ok
test_verification_of_valid_dummy_assertion (browserid.tests.test_verifiers.TestWorkerPoolVerifier) ... ok

----------------------------------------------------------------------
Ran 111 tests in 5.402s

OK (skipped=5)
/nix/store/p1ig36brf4linqrnxlxrh8qhyafds0as-python2.7-PyBrowserID-0.14.0
/nix/store/rb1fcrb851nm195bzmk45i47h4bc02lm-python3.6-PyBrowserID-0.14.0
```
