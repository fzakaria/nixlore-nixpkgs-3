From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.{pydub,readme_renderer,pyfakefs,us,restview}: fix build
Date: Mon, 10 Sep 2018 20:23:07 +0000
Message-ID: <46488.c420047655@nixpkgs.nixlore.dev>
In-Reply-To: <46488@nixpkgs.nixlore.dev>
References: <46488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46488#issuecomment-420047655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46488&attempt_id=bed96337-bb5f-4ca4-aefb-439b464d1738)

Attempted: python27Packages.pyfakefs, python36Packages.pyfakefs

Partial log (click to expand)
```
+ ['Dest']
?   ^


----------------------------------------------------------------------
Ran 1665 tests in 12.704s

FAILED (failures=1, skipped=231, expected failures=1)
builder for '/nix/store/c5k3vir8wszg2vr5vhc3236qk3q80sxf-python3.6-pyfakefs-3.4.3.drv' failed with exit code 1
error: build of '/nix/store/c5k3vir8wszg2vr5vhc3236qk3q80sxf-python3.6-pyfakefs-3.4.3.drv', '/nix/store/rpqk8bywbgp5lvafqlds6h6hbw2jb01i-python2.7-pyfakefs-3.4.3.drv' failed
```
