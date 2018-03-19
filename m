From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix darwin build
Date: Mon, 19 Mar 2018 06:26:23 +0000
Message-ID: <37347.c374112996@nixpkgs.nixlore.dev>
In-Reply-To: <37347@nixpkgs.nixlore.dev>
References: <37347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37347#issuecomment-374112996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37347&attempt_id=df174956-76d9-4cb8-9e8b-b08ab2f27acd)

Attempted: python3Packages.pycurl

Partial log (click to expand)
```
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 11 tests deselected ==============================
= 9 failed, 328 passed, 5 skipped, 11 deselected, 1 warnings in 125.08 seconds =
part1part2
builder for '/nix/store/giczlfv1gn1srgpw9dkg70vdr4q3ivn5-python3.6-pycurl-7.43.0.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/giczlfv1gn1srgpw9dkg70vdr4q3ivn5-python3.6-pycurl-7.43.0.1.drv' failed
```
