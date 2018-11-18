From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.phonenumbers: 8.9.16 -> 8.10.0
Date: Sun, 18 Nov 2018 14:06:18 +0000
Message-ID: <50588.c439695476@nixpkgs.nixlore.dev>
In-Reply-To: <50588@nixpkgs.nixlore.dev>
References: <50588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50588#issuecomment-439695476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50588&attempt_id=94b5f4d4-cc88-4c43-9674-b130ea3363b8)

Attempted: python36Packages.phonenumbers

Partial log (click to expand)
```
testUan (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoicemail (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoip (tests.examplenumberstest.ExampleNumbersTest) ... ok
testWhitespaceInNationalPrefixForParsing (tests.examplenumberstest.ExampleNumbersTest) ... ok

----------------------------------------------------------------------
Ran 26 tests in 8.840s

OK
/nix/store/jg69kva698087l456ss853x1f0qbdim7-python3.6-phonenumbers-8.10.0
```
