From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: fix build
Date: Sun, 18 Mar 2018 08:01:01 +0000
Message-ID: <37147.c373979719@nixpkgs.nixlore.dev>
In-Reply-To: <37147@nixpkgs.nixlore.dev>
References: <37147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37147#issuecomment-373979719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37147&attempt_id=00cd6607-f35a-4b26-b16e-a8020c6ac367)

Attempted: python.pkgs.thumbor, python3.pkgs.thumbor

Partial log (click to expand)
```
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 6 tests deselected ==============================
= 38 failed, 304 passed, 5 skipped, 6 deselected, 1 warnings in 31.02 seconds ==
builder for '/nix/store/h239jz555fij9sw10zgkya1aq24fw8y8-python3.6-pycurl-7.43.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/76c1xakilg7kz89ynby8kg914xq3ph6p-python3.6-thumbor-6.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/76c1xakilg7kz89ynby8kg914xq3ph6p-python3.6-thumbor-6.4.2.drv', '/nix/store/dl0dkzz3x7n37bw9ixhxk1gg429jjpw4-python2.7-thumbor-6.4.2.drv' failed
```
