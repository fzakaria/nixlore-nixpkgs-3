From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 11:08:48 +0000
Message-ID: <46186.c419406807@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419406807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46186&attempt_id=69d45902-6a0d-48a9-9f5e-3adbefe4c0f5)

Attempted: python27Packages.ncclient

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.ncclient

Partial log (click to expand)
```
    self.testcase.assertLessEqual(total_time, self.upper * (1.0 + TOLERANCE))
AssertionError: 0.015455961227416992 not less than or equal to 0.015

----------------------------------------------------------------------
Ran 196 tests in 3.865s

FAILED (SKIP=99, failures=11)
builder for '/nix/store/zsy3603w0isff9xxx7kz2cp5am59l7k3-python2.7-selectors2-2.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/2k2628ipx1b62m6hq9h3cb5sjcncrycz-python2.7-ncclient-0.6.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2k2628ipx1b62m6hq9h3cb5sjcncrycz-python2.7-ncclient-0.6.2.drv' failed
```
