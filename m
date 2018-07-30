From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pytest-flake8: 1.0.1 -> 1.0.2
Date: Mon, 30 Jul 2018 11:02:59 +0000
Message-ID: <44215.c408826744@nixpkgs.nixlore.dev>
In-Reply-To: <44215@nixpkgs.nixlore.dev>
References: <44215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44215#issuecomment-408826744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44215&attempt_id=d8600a07-866b-4f75-a346-4bc332480399)

Attempted: python27Packages.pytest-flake8, python36Packages.pytest-flake8

Partial log (click to expand)
```
pytest_flake8.py .                                                       [  6%]
setup.py .                                                               [ 13%]
test_flake8.py ...........x.                                             [100%]

===================== 14 passed, 1 xfailed in 5.37 seconds =====================
test_flake8.py ...........x.                                             [100%]

===================== 14 passed, 1 xfailed in 5.71 seconds =====================
/nix/store/l2qzz2drzmwkwacwmqd9w4ql36rvrf2d-python2.7-pytest-flake8-1.0.2
/nix/store/smlldnbzpqx97yqfgd7689cccknhpx3f-python3.6-pytest-flake8-1.0.2
```
