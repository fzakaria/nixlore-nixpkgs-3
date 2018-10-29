From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pip-tools: 2.0.2 -> 3.1.0
Date: Mon, 29 Oct 2018 15:07:41 +0000
Message-ID: <48986.c433946452@nixpkgs.nixlore.dev>
In-Reply-To: <48986@nixpkgs.nixlore.dev>
References: <48986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48986#issuecomment-433946452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48986&attempt_id=9b90c2f3-d5af-4f85-be81-38339ef4a5bf)

Attempted: python27Packages.pip-tools

Partial log (click to expand)
```
tests/test_repository_pypi.py .                                          [ 33%]
tests/test_resolver.py .................                                 [ 54%]
tests/test_sync.py .......................                               [ 82%]
tests/test_top_level_editable.py .                                       [ 83%]
tests/test_utils.py ......                                               [ 91%]
tests/test_writer.py .......                                             [100%]

============= 80 passed, 1 skipped, 12 deselected in 3.87 seconds ==============
pytestcachePhase
/nix/store/9w7d35jcffwhal2f2vcbhl79zcl3hg78-python2.7-pip-tools-3.1.0
```
