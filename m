From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.plaid-python: 2.3.0 -> 2.3.3
Date: Sat, 21 Jul 2018 16:42:42 +0000
Message-ID: <43905.c406808773@nixpkgs.nixlore.dev>
In-Reply-To: <43905@nixpkgs.nixlore.dev>
References: <43905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43905#issuecomment-406808773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43905&attempt_id=3a904823-c409-4174-abc2-015b4bb06a4d)

Attempted: python2Packages.plaid-python, python3Packages.plaid-python

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/plaid-python-2.3.3, inifile:
collected 1 item

tests/unit/test_errors.py .                                              [100%]

=========================== 1 passed in 1.04 seconds ===========================
/nix/store/5gvd2vsc5x48la5yka1d4a0dlshfh304-python2.7-plaid-python-2.3.3
/nix/store/z6v60ismdrqn1g4c04x5ppj80119y2my-python3.6-plaid-python-2.3.3
```
