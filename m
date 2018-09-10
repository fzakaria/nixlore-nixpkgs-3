From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Mon, 10 Sep 2018 21:35:11 +0000
Message-ID: <46500.c420069214@nixpkgs.nixlore.dev>
In-Reply-To: <46500@nixpkgs.nixlore.dev>
References: <46500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500#issuecomment-420069214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46500&attempt_id=94242890-cde3-4a87-8b42-aa1c4cdcd2b0)

Attempted: python27Packages.pytestflakes, python36Packages.pytestflakes

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/pytest-flakes-4.0.0, inifile: tox.ini
plugins: flakes-4.0.0, pep8-1.0.6
collected 6 items

test_flakes.py ......

=========================== 6 passed in 1.04 seconds ===========================
/nix/store/dknqmkkykmwis5v8hjc1bsr8iiimz6gz-python2.7-pytest-flakes-4.0.0
/nix/store/xywpabmyrwj2waacggh4chnl5wvwam63-python3.6-pytest-flakes-4.0.0
```
