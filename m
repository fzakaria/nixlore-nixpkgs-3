From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.phonenumbers: 8.9.16 -> 8.10.0
Date: Sun, 18 Nov 2018 14:05:21 +0000
Message-ID: <50588.c439695400@nixpkgs.nixlore.dev>
In-Reply-To: <50588@nixpkgs.nixlore.dev>
References: <50588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50588#issuecomment-439695400
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50588&attempt_id=3e067a66-ce8c-4109-866d-582e263284d7)

Attempted: python36Packages.phonenumbers

Partial log (click to expand)
```
testUan (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoicemail (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoip (tests.examplenumberstest.ExampleNumbersTest) ... ok
testWhitespaceInNationalPrefixForParsing (tests.examplenumberstest.ExampleNumbersTest) ... ok

----------------------------------------------------------------------
Ran 26 tests in 4.494s

OK
/nix/store/kx266pncfwid1p4p8y4pf7db9k6pdgaa-python3.6-phonenumbers-8.10.0
```
