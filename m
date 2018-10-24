From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.grip: 4.4.0 -> 4.5.2
Date: Wed, 24 Oct 2018 17:11:31 +0000
Message-ID: <49050.c432746785@nixpkgs.nixlore.dev>
In-Reply-To: <49050@nixpkgs.nixlore.dev>
References: <49050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49050#issuecomment-432746785
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49050&attempt_id=3bd5c049-2547-4ed9-aead-8b5d4c6f7af7)

Attempted: python36Packages.grip

Partial log (click to expand)
```
============================= test session starts ==============================
platform darwin -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /private/tmp/nix-build-python3.6-grip-4.5.2.drv-0/source, inifile: pytest.ini
collected 22 items / 6 deselected

tests/test_api.py .............                                          [ 81%]
tests/test_cli.py ...                                                    [100%]

=================== 16 passed, 6 deselected in 3.76 seconds ====================
pytestcachePhase
```
