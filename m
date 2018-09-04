From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pytest-fixture-config: disable tests
Date: Tue, 04 Sep 2018 19:24:10 +0000
Message-ID: <46021.c418487866@nixpkgs.nixlore.dev>
In-Reply-To: <46021@nixpkgs.nixlore.dev>
References: <46021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46021#issuecomment-418487866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46021&attempt_id=e82941c6-ca10-462f-ab46-710c1557be83)

Attempted: python27Packages.pytest-fixture-config, python36Packages.pytest-fixture-config

Partial log (click to expand)
```
Requirement already satisfied: more-itertools>=4.0.0 in /nix/store/001clpn178lvlssv4v9wz4bbc3wcpd54-python3.6-more-itertools-4.3.0/lib/python3.6/site-packages (from pytest->pytest-fixture-config==1.3.0) (4.3.0)
Installing collected packages: pytest-fixture-config
Successfully installed pytest-fixture-config-1.3.0
/private/tmp/nix-build-python3.6-pytest-fixture-config-1.3.0.drv-0/pytest-fixture-config-1.3.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9fnkxh800wp1kql8dbyhacdh80mcap7-python3.6-pytest-fixture-config-1.3.0/lib
patching script interpreter paths in /nix/store/a9fnkxh800wp1kql8dbyhacdh80mcap7-python3.6-pytest-fixture-config-1.3.0
/nix/store/fx1xrh1ws5cpqiaiick4kpzz7b2zxyml-python2.7-pytest-fixture-config-1.3.0
/nix/store/a9fnkxh800wp1kql8dbyhacdh80mcap7-python3.6-pytest-fixture-config-1.3.0
```
