From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-binance: init at 0.7.0
Date: Wed, 19 Sep 2018 07:21:58 +0000
Message-ID: <46878.c422686946@nixpkgs.nixlore.dev>
In-Reply-To: <46878@nixpkgs.nixlore.dev>
References: <46878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46878#issuecomment-422686946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46878&attempt_id=019bc022-45f6-40b4-bdad-bb7511c7c91b)

Attempted: pythonPackages.python-binance

Partial log (click to expand)
```
Requirement already satisfied: setuptools in /nix/store/kri0fcj36brbkvrahznis2rl9l4wddrm-python2.7-bootstrapped-pip-18.0/lib/python2.7/site-packages (from PyHamcrest>=1.9.0->Twisted->python-binance==0.7.0) (40.2.0)
Requirement already satisfied: pycparser in /nix/store/hklzcxsqqrhrzabbnsrmii5q6gbxzmki-python2.7-pycparser-2.18/lib/python2.7/site-packages (from cffi!=1.11.3,>=1.7->cryptography->python-binance==0.7.0) (2.18)
Installing collected packages: python-binance
Successfully installed python-binance-0.7.0
/private/tmp/nix-build-python2.7-python-binance-0.7.0.drv-0/python-binance-0.7.0
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b7haf4c8wkqzf0id00p4vflnhhbv950a-python2.7-python-binance-0.7.0/lib
patching script interpreter paths in /nix/store/b7haf4c8wkqzf0id00p4vflnhhbv950a-python2.7-python-binance-0.7.0
/nix/store/b7haf4c8wkqzf0id00p4vflnhhbv950a-python2.7-python-binance-0.7.0
```
