From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phonenumbers: 8.9.3 -> 8.9.5
Date: Mon, 07 May 2018 20:33:37 +0000
Message-ID: <40135.c387196565@nixpkgs.nixlore.dev>
In-Reply-To: <40135@nixpkgs.nixlore.dev>
References: <40135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40135#issuecomment-387196565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40135&attempt_id=3db7b792-a514-4e5c-9ef9-1525dac3f3ec)

Attempted: python27Packages.phonenumbers, python36Packages.phonenumbers

Partial log (click to expand)
```
testTollFree (tests.examplenumberstest.ExampleNumbersTest) ... ok
testUan (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoicemail (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoip (tests.examplenumberstest.ExampleNumbersTest) ... ok
testWhitespaceInNationalPrefixForParsing (tests.examplenumberstest.ExampleNumbersTest) ... ok

----------------------------------------------------------------------
Ran 27 tests in 1.573s

OK
```
