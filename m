From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: fix build
Date: Sun, 18 Mar 2018 09:51:37 +0000
Message-ID: <37147.c373985306@nixpkgs.nixlore.dev>
In-Reply-To: <37147@nixpkgs.nixlore.dev>
References: <37147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37147#issuecomment-373985306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37147&attempt_id=fda3d00e-9692-4302-a9ff-8267c61af8d5)

Attempted: python.pkgs.thumbor

Partial log (click to expand)
```
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 6 tests deselected ==============================
== 4 failed, 339 passed, 7 skipped, 6 deselected, 1 warnings in 60.63 seconds ==
builder for '/nix/store/fnh74x3xp3znp2ck2hxr1lwihynmzw12-python2.7-pycurl-7.43.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/yx3sb5h8h6a0mzcb773mysyxjgdiijdr-python2.7-thumbor-6.4.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yx3sb5h8h6a0mzcb773mysyxjgdiijdr-python2.7-thumbor-6.4.2.drv' failed
```
