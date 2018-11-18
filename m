From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.phonenumbers: 8.9.16 -> 8.10.0
Date: Sun, 18 Nov 2018 14:05:19 +0000
Message-ID: <50588.c439695396@nixpkgs.nixlore.dev>
In-Reply-To: <50588@nixpkgs.nixlore.dev>
References: <50588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50588#issuecomment-439695396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50588&attempt_id=7a5a49fd-f972-4b2f-912b-8239b849a3d3)

Attempted: python36Packages.phonenumbers

Partial log (click to expand)
```
testUan (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoicemail (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoip (tests.examplenumberstest.ExampleNumbersTest) ... ok
testWhitespaceInNationalPrefixForParsing (tests.examplenumberstest.ExampleNumbersTest) ... ok

----------------------------------------------------------------------
Ran 26 tests in 2.125s

OK
/nix/store/7frk1nchiyq0yz3s3mlrnbabga84j3nr-python3.6-phonenumbers-8.10.0
```
