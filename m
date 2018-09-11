From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Tue, 11 Sep 2018 08:24:41 +0000
Message-ID: <46500.c420190378@nixpkgs.nixlore.dev>
In-Reply-To: <46500@nixpkgs.nixlore.dev>
References: <46500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500#issuecomment-420190378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46500&attempt_id=48ba636f-805d-44fd-98db-d49eccc89189)

Attempted: python27Packages.pytestflakes, python36Packages.pytestflakes

Partial log (click to expand)
```
test_flakes.py ......

==================== 6 passed, 1 deselected in 0.22 seconds ====================
collected 7 items / 1 deselected

test_flakes.py ......

==================== 6 passed, 1 deselected in 0.21 seconds ====================
/nix/store/g6sg265xply0s99in4b0igbdxf6s42v0-python2.7-pytest-flakes-4.0.0
/nix/store/cwx5gamnmmwwjh7zp3ch40lzy3m6m31k-python3.6-pytest-flakes-4.0.0
```
