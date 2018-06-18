From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: make tessdata a fixed output derivation
Date: Mon, 18 Jun 2018 21:50:14 +0000
Message-ID: <41227.c398206989@nixpkgs.nixlore.dev>
In-Reply-To: <41227@nixpkgs.nixlore.dev>
References: <41227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41227#issuecomment-398206989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41227&attempt_id=f2a4eebf-7854-43d8-bc0c-fa0116e62c61)

Attempted: python36Packages.pyocr

Partial log (click to expand)
```
test_basic (tests.tests_cuneiform.TestWordBox) ... ok
test_european (tests.tests_cuneiform.TestWordBox) ... ok
test_french (tests.tests_cuneiform.TestWordBox) ... ok
test_write_read (tests.tests_cuneiform.TestWordBox) ... ok

----------------------------------------------------------------------
Ran 65 tests in 20.288s

OK
/nix/store/f1kszp52ni6lvwfgx4pgnxmi6i4akg9k-python3.6-pyocr-0.4.7
```
