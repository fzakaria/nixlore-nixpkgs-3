From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pybrowserid: move expression and 0.9.2 -> 0.14.0
Date: Sat, 30 Jun 2018 12:49:39 +0000
Message-ID: <42814.c401539255@nixpkgs.nixlore.dev>
In-Reply-To: <42814@nixpkgs.nixlore.dev>
References: <42814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42814#issuecomment-401539255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42814&attempt_id=6aaee6a9-c798-4a3a-b386-9421158d5774)

Attempted: python27Packages.pybrowserid, python36Packages.pybrowserid

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.syncserver

Partial log (click to expand)
```
test_loading_from_pem_data (browserid.tests.test_jwt.TestRS64KeyPair) ... ok
test_loading_from_pem_data_filename (browserid.tests.test_jwt.TestRS64KeyPair) ... ok
test_verification (browserid.tests.test_jwt.TestRS64KeyPair) ... ok

----------------------------------------------------------------------
Ran 111 tests in 5.059s

OK (skipped=5)
/nix/store/5h2w5f5ah6kddpnsh82hlaphnjc9md39-python2.7-PyBrowserID-0.14.0
/nix/store/1i4dxmmqkjclkqfz6dvhhpq4ynwrd739-python3.6-PyBrowserID-0.14.0
```
