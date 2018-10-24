From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pip-tools: 2.0.2 -> 3.1.0
Date: Wed, 24 Oct 2018 10:21:25 +0000
Message-ID: <48986.c432600857@nixpkgs.nixlore.dev>
In-Reply-To: <48986@nixpkgs.nixlore.dev>
References: <48986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48986#issuecomment-432600857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48986&attempt_id=b81ce3c9-2519-4d10-b88f-048c3909afea)

Attempted: python36Packages.pip-tools

Partial log (click to expand)
```
tests/test_repository_pypi.py .                                          [ 33%]
tests/test_resolver.py .................                                 [ 54%]
tests/test_sync.py .......................                               [ 82%]
tests/test_top_level_editable.py .                                       [ 83%]
tests/test_utils.py ......                                               [ 91%]
tests/test_writer.py .......                                             [100%]

============= 80 passed, 1 skipped, 12 deselected in 28.67 seconds =============
pytestcachePhase
/nix/store/s3l3j296wr938kfd84ac6xckdh3i25n3-python3.6-pip-tools-3.1.0
```
