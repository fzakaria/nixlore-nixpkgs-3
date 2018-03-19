From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix darwin build
Date: Mon, 19 Mar 2018 06:26:17 +0000
Message-ID: <37347.c374112978@nixpkgs.nixlore.dev>
In-Reply-To: <37347@nixpkgs.nixlore.dev>
References: <37347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37347#issuecomment-374112978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37347&attempt_id=5966319b-02d5-4248-934e-e04ca2469c79)

Attempted: python2Packages.pycurl

Partial log (click to expand)
```
===End Flaky Test Report===

=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 11 tests deselected ==============================
====== 338 passed, 7 skipped, 11 deselected, 1 warnings in 114.46 seconds ======
/nix/store/7bhianr8cx1y9kw2ffx9j898g5nvy1x5-python2.7-pycurl-7.43.0.1
```
