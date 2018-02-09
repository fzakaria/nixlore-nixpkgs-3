From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 15:32:39 +0000
Message-ID: <34761.c364466748@nixpkgs.nixlore.dev>
In-Reply-To: <34761@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#issuecomment-364466748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34761&attempt_id=abe8dc1d-258c-4ac6-bc55-e372561972fe)

Partial log (click to expand)
```
Test the WhiteSpaceParser with stripping on an empty file ... ok
test_strip_mixed (tests.test_parser.TestWhiteSpaceParser) ... ok
test_strip_single (tests.test_parser.TestWhiteSpaceParser) ... ok

----------------------------------------------------------------------
Ran 17 tests in 0.017s

OK
/nix/store/k71q09f2zspzy0jcl9pnmlw68457c3x1-python2.7-pyparser-1.0
/nix/store/0kzyws2pi2l79ils7n532bzgrr0i7682-python3.6-pyparser-1.0
```
