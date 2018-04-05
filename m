From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: init at 18.4a0
Date: Thu, 05 Apr 2018 07:10:16 +0000
Message-ID: <38386.c378840998@nixpkgs.nixlore.dev>
In-Reply-To: <38386@nixpkgs.nixlore.dev>
References: <38386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38386#issuecomment-378840998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38386&attempt_id=3e635397-e80d-4599-9381-480290d13d11)

Attempted: python3.pkgs.black

Partial log (click to expand)
```
test_report (tests.test_black.BlackTestCase) ... ok
test_self (tests.test_black.BlackTestCase) ... ok
test_setup (tests.test_black.BlackTestCase) ... ok
test_string_quotes (tests.test_black.BlackTestCase) ... ok

----------------------------------------------------------------------
Ran 27 tests in 39.698s

OK
/nix/store/slq1glxq1lxidcsncgh3zgnfs4pi9q9s-python3.6-black-18.4a0
```
