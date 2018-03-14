From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: Fix darwin build
Date: Wed, 14 Mar 2018 19:41:49 +0000
Message-ID: <37008.c373150073@nixpkgs.nixlore.dev>
In-Reply-To: <37008@nixpkgs.nixlore.dev>
References: <37008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37008#issuecomment-373150073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37008&attempt_id=8e46dfe5-8cc0-469f-9f95-19981cab7151)

Attempted: pythonPackages.pycurl

Partial log (click to expand)
```
tests/write_to_stringio_test.py .s                                       [100%]

=============================== warnings summary ===============================
tests/setopt_lifecycle_test.py::TestString
  cannot collect test class 'TestString' because it has a __new__ constructor

-- Docs: http://doc.pytest.org/en/latest/warnings.html
============================== 2 tests deselected ==============================
======= 184 passed, 7 skipped, 2 deselected, 1 warnings in 16.43 seconds =======
/nix/store/y11k7vhh53afz09l5909rcadsrm7nxw9-python2.7-pycurl-7.19.5.1
```
