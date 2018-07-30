From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pytest-flake8: 1.0.1 -> 1.0.2
Date: Mon, 30 Jul 2018 11:03:20 +0000
Message-ID: <44215.c408826818@nixpkgs.nixlore.dev>
In-Reply-To: <44215@nixpkgs.nixlore.dev>
References: <44215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44215#issuecomment-408826818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44215&attempt_id=70efb8f3-2b70-4419-b9e0-fb822a0d7866)

Attempted: python27Packages.pytest-flake8, python36Packages.pytest-flake8

Partial log (click to expand)
```
pytest_flake8.py .                                                       [  6%]
setup.py .                                                               [ 13%]
test_flake8.py ...........x.                                             [100%]

==================== 14 passed, 1 xfailed in 33.14 seconds =====================
test_flake8.py ...........x.                                             [100%]

==================== 14 passed, 1 xfailed in 31.23 seconds =====================
/nix/store/4crnxc0qkph19icnk3y572670fws1rnb-python2.7-pytest-flake8-1.0.2
/nix/store/v89cbga00j6agvfnq6pvr7cb2wg2snr2-python3.6-pytest-flake8-1.0.2
```
