From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Mon, 10 Sep 2018 21:34:32 +0000
Message-ID: <46500.c420069050@nixpkgs.nixlore.dev>
In-Reply-To: <46500@nixpkgs.nixlore.dev>
References: <46500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500#issuecomment-420069050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46500&attempt_id=3bf4ecf8-14c1-4b82-8540-990ffa449cdb)

Attempted: python27Packages.pytestflakes, python36Packages.pytestflakes

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/pytest-flakes-4.0.0, inifile: tox.ini
plugins: flakes-4.0.0, pep8-1.0.6
collected 6 items

test_flakes.py ......

=========================== 6 passed in 0.22 seconds ===========================
/nix/store/s56yrkpa5knf4ra519879yxb81rxw0hh-python2.7-pytest-flakes-4.0.0
/nix/store/gknxjf368g4cdnqbgnm0hrjsdxvwbsh5-python3.6-pytest-flakes-4.0.0
```
