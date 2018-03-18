From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix darwin build
Date: Sun, 18 Mar 2018 22:49:42 +0000
Message-ID: <37347.c374061238@nixpkgs.nixlore.dev>
In-Reply-To: <37347@nixpkgs.nixlore.dev>
References: <37347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37347#issuecomment-374061238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37347&attempt_id=98d4c38b-0a7a-47df-bc60-e04430c32039)

Attempted: python3.pkgs.pycurl

Partial log (click to expand)
```
=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 11 tests deselected ==============================
= 2 failed, 335 passed, 5 skipped, 11 deselected, 1 warnings in 71.99 seconds ==
part1part2
builder for '/nix/store/giczlfv1gn1srgpw9dkg70vdr4q3ivn5-python3.6-pycurl-7.43.0.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/giczlfv1gn1srgpw9dkg70vdr4q3ivn5-python3.6-pycurl-7.43.0.1.drv' failed
```
