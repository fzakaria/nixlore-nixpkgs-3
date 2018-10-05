From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.histbook: init at 1.2.3
Date: Fri, 05 Oct 2018 19:51:59 +0000
Message-ID: <47929.c427480305@nixpkgs.nixlore.dev>
In-Reply-To: <47929@nixpkgs.nixlore.dev>
References: <47929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47929#issuecomment-427480305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47929&attempt_id=43bede4f-3a44-4b43-8e35-921f05722e33)

Attempted: python2Packages.histbook, python3Packages.histbook

Partial log (click to expand)
```
test_mul (tests.test_book.TestBook) ... ok
test_rmul (tests.test_book.TestBook) ... ok
test_views (tests.test_book.TestBook) ... ok

----------------------------------------------------------------------
Ran 62 tests in 0.309s

OK
/nix/store/73lszpr0mfza9iahmm01hrvdfkgfjyb6-python2.7-histbook-1.2.3
/nix/store/zxn7lswbx85h4283i32zaaa1fm7yyya0-python3.6-histbook-1.2.3
```
