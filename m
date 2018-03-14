From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Wed, 14 Mar 2018 17:47:54 +0000
Message-ID: <36944.c373114175@nixpkgs.nixlore.dev>
In-Reply-To: <36944@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#issuecomment-373114175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36944&attempt_id=f02a8a45-c413-4493-8dc2-bca17b15cf57)

Attempted: python2.pkgs.nevow

Partial log (click to expand)
```
    assertion_func(first, second, msg=msg)
  File "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/lib/python2.7/unittest/case.py", line 506, in _baseAssertEqual
    raise self.failureException(msg)
twisted.trial.unittest.FailTest: 'g:h' != 'g:///h'

nevow.test.test_url.Serialization.test_rfc1808
-------------------------------------------------------------------------------
Ran 902 tests in 1.446s

PASSED (skips=29, expectedFailures=4, successes=869)
```
