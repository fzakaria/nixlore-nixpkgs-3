From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.Tensorflow: fix dependencies
Date: Sat, 09 Jun 2018 13:31:51 +0000
Message-ID: <41628.c395969611@nixpkgs.nixlore.dev>
In-Reply-To: <41628@nixpkgs.nixlore.dev>
References: <41628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41628#issuecomment-395969611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41628&attempt_id=bc2f7750-eac4-42da-a9bb-8eb6b80514c6)

Attempted: python2.pkgs.gast, python3.pkgs.gast

Partial log (click to expand)
```
test_JoinedStr (tests.test_compat.CompatTestCase) ... ok
test_KeywordOnlyArgument (tests.test_compat.CompatTestCase) ... ok
test_TryExceptNamed (tests.test_compat.CompatTestCase) ... ok

----------------------------------------------------------------------
Ran 22 tests in 1.068s

OK
/nix/store/flgyx4l0m3g620q628zf8zadjscx5a38-python2.7-gast-0.2.0
/nix/store/k2b6v6gqzi7djgwsg9zflsrr6x3m1jkz-python3.6-gast-0.2.0
```
