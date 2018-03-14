From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: Fix darwin build
Date: Wed, 14 Mar 2018 19:41:37 +0000
Message-ID: <37008.c373150014@nixpkgs.nixlore.dev>
In-Reply-To: <37008@nixpkgs.nixlore.dev>
References: <37008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37008#issuecomment-373150014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37008&attempt_id=76f847b0-a329-448c-91d5-99399bbed506)

Attempted: pythonPackages.pycurl

Partial log (click to expand)
```
tests/write_to_stringio_test.py .s                                       [100%]

=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 2 tests deselected ==============================
======= 184 passed, 7 skipped, 2 deselected, 1 warnings in 13.89 seconds =======
/nix/store/sc2zaygahgfm520d5w98i4drndib87c3-python2.7-pycurl-7.19.5.1
```
