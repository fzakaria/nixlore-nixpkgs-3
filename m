From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pip-tools: 2.0.2 -> 3.1.0
Date: Mon, 29 Oct 2018 15:08:02 +0000
Message-ID: <48986.c433946584@nixpkgs.nixlore.dev>
In-Reply-To: <48986@nixpkgs.nixlore.dev>
References: <48986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48986#issuecomment-433946584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48986&attempt_id=b7768ada-007d-4501-9d2b-fe25d4e4a977)

Attempted: python27Packages.pip-tools

Partial log (click to expand)
```
tests/test_repository_pypi.py .                                          [ 33%]
tests/test_resolver.py .................                                 [ 54%]
tests/test_sync.py .......................                               [ 82%]
tests/test_top_level_editable.py .                                       [ 83%]
tests/test_utils.py ......                                               [ 91%]
tests/test_writer.py .......                                             [100%]

============= 80 passed, 1 skipped, 12 deselected in 28.00 seconds =============
pytestcachePhase
/nix/store/iqx7qi56y076kwqwaspbld5yv5pzxvnk-python2.7-pip-tools-3.1.0
```
