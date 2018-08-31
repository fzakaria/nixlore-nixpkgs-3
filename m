From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httpsig: init at 1.2.0
Date: Fri, 31 Aug 2018 03:46:18 +0000
Message-ID: <45829.c417543303@nixpkgs.nixlore.dev>
In-Reply-To: <45829@nixpkgs.nixlore.dev>
References: <45829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45829#issuecomment-417543303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45829&attempt_id=ca24c77e-b6bd-4947-bdbd-af91ba41d769)

Attempted: python2.pkgs.httpsig, python3.pkgs.httpsig

Partial log (click to expand)
```
test_all (httpsig.tests.test_signature.TestSign) ... ok
test_basic (httpsig.tests.test_signature.TestSign) ... ok
test_default (httpsig.tests.test_signature.TestSign) ... ok

----------------------------------------------------------------------
Ran 68 tests in 0.836s

OK
/nix/store/jm56clmz31i2rqfsfk6064x3vas28xfg-python2.7-httpsig-1.2.0
/nix/store/f7k8451rm775xcimsl0yzppw66s30hx4-python3.6-httpsig-1.2.0
```
