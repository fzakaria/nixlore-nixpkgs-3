From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-gnupg: 0.4.1 -> 0.4.2
Date: Sun, 01 Apr 2018 21:41:15 +0000
Message-ID: <38310.c377818887@nixpkgs.nixlore.dev>
In-Reply-To: <38310@nixpkgs.nixlore.dev>
References: <38310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38310#issuecomment-377818887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38310&attempt_id=644e1c4f-b3ad-428a-8289-a36a6878a0eb)

Attempted: python27Packages.python-gnupg, python36Packages.python-gnupg

Partial log (click to expand)
```
Test that signing and verification works via the GPG output ... ok
test_signature_verification (test_gnupg.GPGTestCase)
Test that signing and verification works ... ok

----------------------------------------------------------------------
Ran 23 tests in 95.520s

OK
/nix/store/xc9z3gacjk6zqpq4dbpfb4ydqb15pksa-python2.7-python-gnupg-0.4.2
/nix/store/wj4a1pcqnkrcs1bqc8a3l5lacmwi1k72-python3.6-python-gnupg-0.4.2
```
