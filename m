From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pystemd: init at 0.5.0
Date: Sat, 29 Sep 2018 19:12:41 +0000
Message-ID: <47517.c425669034@nixpkgs.nixlore.dev>
In-Reply-To: <47517@nixpkgs.nixlore.dev>
References: <47517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47517#issuecomment-425669034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47517&attempt_id=1065a94d-161b-4ac0-a072-5ad5ab0062a7)

Attempted: python36Packages.pystemd, python27Packages.pystemd

Partial log (click to expand)
```

tests/test_base.py ..                                                    [  9%]
tests/test_daemon.py ...                                                 [ 22%]
tests/test_dbus_arg_parsing.py ............                              [ 77%]
tests/test_dbuslib.py ..                                                 [ 86%]
tests/test_utils.py ...                                                  [100%]

========================== 22 passed in 0.19 seconds ===========================
/nix/store/chpv170bwqwnz2sxhr23rpval18dyi73-python3.6-pystemd-0.5.0
/nix/store/99bry8laim33k79c4zcpdfz85l8nkjx7-python2.7-pystemd-0.5.0
```
