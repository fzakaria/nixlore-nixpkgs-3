From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 14:22:51 +0000
Message-ID: <38483.c379268868@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379268868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=dd9d2eed-9b72-4b70-87eb-c25416e48b26)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, python

Partial log (click to expand)
```

test_junit_classname.py .                                                [100%]

 generated xml file: /build/pytest-of-nixbld/pytest-0/test_junit_classname0/TEST.xml
=========================== 1 passed in 0.91 seconds ===========================
=============== 1 failed, 13 passed, 1 xfailed in 17.04 seconds ================
builder for '/nix/store/ib1jyskpla8417z8gc7rxp7l072zm083-python3.6-pytest-flake8-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/wvrs1i6a78j3wcmvs9z2rwila18lrv9r-python3.6-keyring-12.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7bq6jngcvwhj4v61x7nks3s3j035khji-bonfire-unstable-2017-01-19.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/7bq6jngcvwhj4v61x7nks3s3j035khji-bonfire-unstable-2017-01-19.drv' failed
```
