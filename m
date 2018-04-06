From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 17:22:56 +0000
Message-ID: <38483.c379320319@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379320319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=d3abc33c-d9a2-46bb-9792-a0a00de24b98)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

Partial log (click to expand)
```

test_junit_classname.py .                                                [100%]

 generated xml file: /build/pytest-of-nixbld/pytest-0/test_junit_classname0/TEST.xml
=========================== 1 passed in 0.12 seconds ===========================
================ 1 failed, 13 passed, 1 xfailed in 2.16 seconds ================
builder for '/nix/store/ci99ifkj05qchycdkgc027w27w79gf91-python3.6-pytest-flake8-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/zackmkiqg9s2irs7hyqx6s82c6415q82-python3.6-keyring-12.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/38m2zca50rkjim776rdwjpxxsdg7nrj3-bonfire-unstable-2017-01-19.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/38m2zca50rkjim776rdwjpxxsdg7nrj3-bonfire-unstable-2017-01-19.drv' failed
```
