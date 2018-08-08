From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:39:22 +0000
Message-ID: <44657.c411544551@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411544551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=9bcea24e-33c5-418d-abe5-a5bedb2ceefe)

Attempted: python2.pkgs.pytest-timeout, python3.pkgs.pytest-timeout, python2.pkgs.pytest-faulthandler, python3.pkgs.pytest-faulthandler

Partial log (click to expand)
```
plugins: timeout-1.3.1
collected 35 items

test_pytest_timeout.py ...................................               [100%]

========================= 35 passed in 517.85 seconds ==========================
test_pytest_timeout.py ...................................               [100%]

========================= 35 passed in 527.26 seconds ==========================
error: build of '/nix/store/n77309chczgsd6bbvkl6cjj4q5v6jw2q-python3.6-pytest-faulthandler-1.5.0.drv', '/nix/store/x1sdwl4z2mfhl301ha5ifnrr89if7cj8-python2.7-pytest-faulthandler-1.5.0.drv' failed
```
