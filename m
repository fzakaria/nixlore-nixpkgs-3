From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.slackclient:1.0.0 -> 1.2.1 | refactor
Date: Sat, 28 Jul 2018 07:45:56 +0000
Message-ID: <44155.c408590056@nixpkgs.nixlore.dev>
In-Reply-To: <44155@nixpkgs.nixlore.dev>
References: <44155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44155#issuecomment-408590056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44155&attempt_id=4ca31e57-3e03-459d-8c2d-bcbbb87d3ed8)

Attempted: pythonPackages.slackclient, python3Packages.slackclient

Partial log (click to expand)
```
tests/test_channel.py .....                                              [ 26%]
tests/test_slackclient.py ......                                         [ 57%]
tests/test_slackrequest.py ........                                      [100%]



========================== 19 passed in 0.30 seconds ===========================
Coverage.py warning: No data was collected. (no-data-collected)
/nix/store/54d1lmmb2cm8q5blk6z5bdlx8056qy67-python2.7-python-slackclient-1.2.1
/nix/store/hwpzy7gwg16jr9jcsh9askjc9i8lpr4q-python3.6-python-slackclient-1.2.1
```
