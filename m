From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: fix build
Date: Sun, 18 Mar 2018 09:35:23 +0000
Message-ID: <37147.c373984399@nixpkgs.nixlore.dev>
In-Reply-To: <37147@nixpkgs.nixlore.dev>
References: <37147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37147#issuecomment-373984399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37147&attempt_id=c70a4f9e-c860-4e10-bcd3-1e4d1b709cc2)

Attempted: python.pkgs.thumbor, python3.pkgs.thumbor

Partial log (click to expand)
```
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 6 tests deselected ==============================
== 4 failed, 338 passed, 5 skipped, 6 deselected, 1 warnings in 68.95 seconds ==
part1part2
builder for '/nix/store/y3vh4crcy7mkrs347cg4vvw7jfwa5amn-python3.6-pycurl-7.43.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/irq5g518xdl2mv23vd4j6vd4caz5k2h9-python3.6-thumbor-6.4.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/irq5g518xdl2mv23vd4j6vd4caz5k2h9-python3.6-thumbor-6.4.2.drv', '/nix/store/yx3sb5h8h6a0mzcb773mysyxjgdiijdr-python2.7-thumbor-6.4.2.drv' failed
```
