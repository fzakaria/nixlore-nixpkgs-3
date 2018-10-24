From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.grip: 4.4.0 -> 4.5.2
Date: Wed, 24 Oct 2018 17:11:07 +0000
Message-ID: <49050.c432746619@nixpkgs.nixlore.dev>
In-Reply-To: <49050@nixpkgs.nixlore.dev>
References: <49050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49050#issuecomment-432746619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49050&attempt_id=863a37bb-639b-4c8c-bc25-ca21b7fc7961)

Attempted: python36Packages.grip

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile: pytest.ini
collected 22 items / 6 deselected

tests/test_api.py .............                                          [ 81%]
tests/test_cli.py ...                                                    [100%]

=================== 16 passed, 6 deselected in 7.63 seconds ====================
pytestcachePhase
/nix/store/vfx1l6csq4zhrzjnzj6clbcz8d1c5r9x-python3.6-grip-4.5.2
```
