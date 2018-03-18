From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: Fix darwin build
Date: Sun, 18 Mar 2018 09:44:19 +0000
Message-ID: <37008.c373984935@nixpkgs.nixlore.dev>
In-Reply-To: <37008@nixpkgs.nixlore.dev>
References: <37008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37008#issuecomment-373984935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37008&attempt_id=1aa2ba4b-d361-43dc-aa78-c3d758a555af)

Attempted: python3.pkgs.pycurl

Partial log (click to expand)
```
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 6 tests deselected ==============================
== 8 failed, 334 passed, 5 skipped, 6 deselected, 1 warnings in 59.75 seconds ==
part1part2
builder for '/nix/store/y3vh4crcy7mkrs347cg4vvw7jfwa5amn-python3.6-pycurl-7.43.0.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/y3vh4crcy7mkrs347cg4vvw7jfwa5amn-python3.6-pycurl-7.43.0.1.drv' failed
```
