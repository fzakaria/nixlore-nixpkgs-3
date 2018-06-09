From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Sat, 09 Jun 2018 13:31:55 +0000
Message-ID: <41628.c395969620@nixpkgs.nixlore.dev>
In-Reply-To: <41628@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#issuecomment-395969620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41628&attempt_id=98ca0af9-7f62-439a-8fb1-23c76985aaa1)

Attempted: python2.pkgs.gast, python3.pkgs.gast

Partial log (click to expand)
```
testCompile (tests.test_self.SelfTestCase) ... ok
testParse (tests.test_self.SelfTestCase) ... ok
test_unparse (tests.test_self.SelfTestCase) ... ok

----------------------------------------------------------------------
Ran 22 tests in 0.197s

OK
/nix/store/b9052qw3m86fyls0gd76ljsqnzxl5dpb-python2.7-gast-0.2.0
/nix/store/wazpwmx9m6ijcqix545fhihc1cg5jv6a-python3.6-gast-0.2.0
```
