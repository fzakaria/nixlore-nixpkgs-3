From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytestflakes: fix build
Date: Tue, 11 Sep 2018 08:24:57 +0000
Message-ID: <46500.c420190455@nixpkgs.nixlore.dev>
In-Reply-To: <46500@nixpkgs.nixlore.dev>
References: <46500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46500#issuecomment-420190455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46500&attempt_id=014c1112-02d4-4639-8d88-7bafc2172424)

Attempted: python27Packages.pytestflakes, python36Packages.pytestflakes

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/pytest-flakes-4.0.0, inifile: tox.ini
plugins: flakes-4.0.0, pep8-1.0.6
collected 7 items / 1 deselected

test_flakes.py ......

==================== 6 passed, 1 deselected in 0.25 seconds ====================
/nix/store/xfmhmlaqk5zfn9bcz6y841rqwhjk212k-python2.7-pytest-flakes-4.0.0
/nix/store/a49nb3dalma2c2xvgcn0prinpj78g3ql-python3.6-pytest-flakes-4.0.0
```
