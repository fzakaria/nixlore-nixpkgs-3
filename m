From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pystemd: init at 0.5.0
Date: Sat, 29 Sep 2018 19:12:12 +0000
Message-ID: <47517.c425668995@nixpkgs.nixlore.dev>
In-Reply-To: <47517@nixpkgs.nixlore.dev>
References: <47517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47517#issuecomment-425668995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47517&attempt_id=7c155949-c3b3-485b-905b-b532173832de)

Attempted: python36Packages.pystemd, python27Packages.pystemd

Partial log (click to expand)
```

tests/test_base.py ..                                                    [  9%]
tests/test_daemon.py ...                                                 [ 22%]
tests/test_dbus_arg_parsing.py ............                              [ 77%]
tests/test_dbuslib.py ..                                                 [ 86%]
tests/test_utils.py ...                                                  [100%]

========================== 22 passed in 0.16 seconds ===========================
/nix/store/pv18y75iawz6yniivlkdh5g6yj3knakq-python3.6-pystemd-0.5.0
/nix/store/6g9nl8lvm2mzg3bidj4digvmawydigma-python2.7-pystemd-0.5.0
```
