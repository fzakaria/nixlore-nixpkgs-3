From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-repeat: 0.6.0 -> 0.7.0
Date: Fri, 09 Nov 2018 04:36:42 +0000
Message-ID: <49977.c437247602@nixpkgs.nixlore.dev>
In-Reply-To: <49977@nixpkgs.nixlore.dev>
References: <49977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49977#issuecomment-437247602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49977&attempt_id=a6f09791-fd23-4e27-a260-3924d3591c4c)

Attempted: python36Packages.pytest-repeat

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/pytest-repeat-0.7.0, inifile:
plugins: repeat-0.7.0
collected 15 items

test_repeat.py ...............                                           [100%]

========================== 15 passed in 1.31 seconds ===========================
pytestcachePhase
/nix/store/dm737h2mmpww00l3yxsscl5g9d9llbg4-python3.6-pytest-repeat-0.7.0
```
