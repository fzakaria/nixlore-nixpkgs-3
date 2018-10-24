From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pip-tools: 2.0.2 -> 3.1.0
Date: Wed, 24 Oct 2018 10:21:29 +0000
Message-ID: <48986.c432600872@nixpkgs.nixlore.dev>
In-Reply-To: <48986@nixpkgs.nixlore.dev>
References: <48986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48986#issuecomment-432600872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48986&attempt_id=c833385e-6994-4e8b-a820-3c0a797f4353)

Attempted: python36Packages.pip-tools

Partial log (click to expand)
```
tests/test_repository_pypi.py .                                          [ 33%]
tests/test_resolver.py .................                                 [ 54%]
tests/test_sync.py .......................                               [ 82%]
tests/test_top_level_editable.py .                                       [ 83%]
tests/test_utils.py ......                                               [ 91%]
tests/test_writer.py .......                                             [100%]

============= 80 passed, 1 skipped, 12 deselected in 3.82 seconds ==============
pytestcachePhase
/nix/store/cj4paqin0rqflw5imb2ykvmpr426qhiz-python3.6-pip-tools-3.1.0
```
