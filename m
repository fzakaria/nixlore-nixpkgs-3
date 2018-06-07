From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Thu, 07 Jun 2018 16:26:05 +0000
Message-ID: <41628.c395482540@nixpkgs.nixlore.dev>
In-Reply-To: <41628@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#issuecomment-395482540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41628&attempt_id=e6c4f5a6-81a7-4823-be30-be6f7f8d4509)

Attempted: python2.pkgs.gast, python3.pkgs.gast

Partial log (click to expand)
```
OK
testParse (tests.test_self.SelfTestCase) ... ok
test_unparse (tests.test_self.SelfTestCase) ... ok

----------------------------------------------------------------------
Ran 22 tests in 0.161s

OK
/nix/store/wb7md196ajxyfr0kf383l165lrypgyk5-python2.7-gast-0.2.0
/nix/store/9lzxn69v22177a8rz8m2wkrixs2ryrri-python3.6-gast-0.2.0
```
