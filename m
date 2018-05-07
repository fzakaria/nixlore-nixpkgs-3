From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phonenumbers: 8.9.3 -> 8.9.5
Date: Mon, 07 May 2018 20:34:47 +0000
Message-ID: <40135.c387196916@nixpkgs.nixlore.dev>
In-Reply-To: <40135@nixpkgs.nixlore.dev>
References: <40135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40135#issuecomment-387196916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40135&attempt_id=d52a89ca-264b-4272-8e00-2c71825a9c20)

Attempted: python27Packages.phonenumbers, python36Packages.phonenumbers

Partial log (click to expand)
```
testVoicemail (tests.examplenumberstest.ExampleNumbersTest) ... ok
testVoip (tests.examplenumberstest.ExampleNumbersTest) ... ok
testWhitespaceInNationalPrefixForParsing (tests.examplenumberstest.ExampleNumbersTest) ... ok

----------------------------------------------------------------------
Ran 27 tests in 27.593s

OK
/nix/store/0x0im51ddlhv07rrhaww6apmqqlzgd3p-python2.7-phonenumbers-8.9.5
/nix/store/p0imgnzp0zc3fic6n11ar2lcagbyjq1c-python3.6-phonenumbers-8.9.5
```
