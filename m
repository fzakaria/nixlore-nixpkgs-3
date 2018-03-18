From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: Fix darwin build
Date: Sun, 18 Mar 2018 09:54:10 +0000
Message-ID: <37008.c373985447@nixpkgs.nixlore.dev>
In-Reply-To: <37008@nixpkgs.nixlore.dev>
References: <37008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37008#issuecomment-373985447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37008&attempt_id=da555956-3cfc-4125-895b-c38ad274dd23)

Attempted: python2.pkgs.pycurl

Partial log (click to expand)
```
Using /build/pycurl-7.43.0.1/tests/fake-curl/curl-config-empty ()
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 6 tests deselected ==============================
== 4 failed, 339 passed, 7 skipped, 6 deselected, 1 warnings in 67.78 seconds ==
builder for '/nix/store/fnh74x3xp3znp2ck2hxr1lwihynmzw12-python2.7-pycurl-7.43.0.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/fnh74x3xp3znp2ck2hxr1lwihynmzw12-python2.7-pycurl-7.43.0.1.drv' failed
```
