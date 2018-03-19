From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix darwin build
Date: Mon, 19 Mar 2018 06:23:40 +0000
Message-ID: <37347.c374112584@nixpkgs.nixlore.dev>
In-Reply-To: <37347@nixpkgs.nixlore.dev>
References: <37347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37347#issuecomment-374112584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37347&attempt_id=883bcde1-2532-43a4-a8bc-9177215e90c5)

Attempted: python2Packages.pycurl

Partial log (click to expand)
```
===End Flaky Test Report===

=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================= 11 tests deselected ==============================
====== 338 passed, 7 skipped, 11 deselected, 1 warnings in 17.77 seconds =======
/nix/store/j7x34ah5gmprz986wx5mwjgj4lzjzvrb-python2.7-pycurl-7.43.0.1
```
