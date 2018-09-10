From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Mon, 10 Sep 2018 21:34:37 +0000
Message-ID: <46500.c420069074@nixpkgs.nixlore.dev>
In-Reply-To: <46500@nixpkgs.nixlore.dev>
References: <46500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500#issuecomment-420069074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46500&attempt_id=04283352-d983-45af-a739-41d4540250bc)

Attempted: python27Packages.pytestflakes, python36Packages.pytestflakes

Partial log (click to expand)
```
collected 6 items

test_flakes.py ......

=========================== 6 passed in 0.22 seconds ===========================
test_flakes.py ......

=========================== 6 passed in 0.22 seconds ===========================
/nix/store/l9sy8yjxba5vacf54p24van4h3yy8340-python2.7-pytest-flakes-4.0.0
/nix/store/pgqfkbphjgbjfzrwwp3mylwkzxmbm2yb-python3.6-pytest-flakes-4.0.0
```
