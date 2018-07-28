From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.slackclient:1.0.0 -> 1.2.1 | refactor
Date: Sat, 28 Jul 2018 07:45:29 +0000
Message-ID: <44155.c408590030@nixpkgs.nixlore.dev>
In-Reply-To: <44155@nixpkgs.nixlore.dev>
References: <44155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44155#issuecomment-408590030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44155&attempt_id=2face634-84e0-4897-8659-d5b3a1e6d893)

Attempted: pythonPackages.slackclient, python3Packages.slackclient

Partial log (click to expand)
```
tests/test_channel.py .....                                              [ 26%]
tests/test_slackclient.py ......                                         [ 57%]
tests/test_slackrequest.py ........                                      [100%]



========================== 19 passed in 1.14 seconds ===========================
Coverage.py warning: No data was collected. (no-data-collected)
/nix/store/a9x5sjarx4xfb4qki818iipb55kxrbwh-python2.7-python-slackclient-1.2.1
/nix/store/ab5pva8zc90dmnpqjf3b5kmc5d9bp34f-python3.6-python-slackclient-1.2.1
```
