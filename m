From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Sat, 09 Jun 2018 13:32:22 +0000
Message-ID: <41628.c395969662@nixpkgs.nixlore.dev>
In-Reply-To: <41628@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#issuecomment-395969662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41628&attempt_id=3a263653-74b9-46e9-952f-edc7fa806af6)

Attempted: python2.pkgs.gast, python3.pkgs.gast

Partial log (click to expand)
```
testCompile (tests.test_self.SelfTestCase) ... ok
testParse (tests.test_self.SelfTestCase) ... ok
test_unparse (tests.test_self.SelfTestCase) ... ok

----------------------------------------------------------------------
Ran 22 tests in 0.149s

OK
/nix/store/jg2hdsx0309h0yakhjad3lmydn0rix1n-python2.7-gast-0.2.0
/nix/store/k64i6dlxrgjcw9xnpalbqqx4ag5vyy1h-python3.6-gast-0.2.0
```
