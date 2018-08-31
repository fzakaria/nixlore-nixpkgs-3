From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httpsig: init at 1.2.0
Date: Fri, 31 Aug 2018 03:46:46 +0000
Message-ID: <45829.c417543376@nixpkgs.nixlore.dev>
In-Reply-To: <45829@nixpkgs.nixlore.dev>
References: <45829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45829#issuecomment-417543376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45829&attempt_id=408d2f0f-6bd6-4a9b-b4c6-7de2758f0368)

Attempted: python2.pkgs.httpsig, python3.pkgs.httpsig

Partial log (click to expand)
```
test_incorrect_headers (httpsig.tests.test_verify.TestVerifyRSASHA512) ... ok
test_signed_headers (httpsig.tests.test_verify.TestVerifyRSASHA512) ... ok
test_get_fingerprint (httpsig.tests.test_utils.TestUtils) ... ok

----------------------------------------------------------------------
Ran 68 tests in 5.403s

OK
/nix/store/b932v64y5gaa2wn12yynv0d5qayw496q-python2.7-httpsig-1.2.0
/nix/store/miir7m1l6b83zncq03xxvnrw0zrzvk5w-python3.6-httpsig-1.2.0
```
