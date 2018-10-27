From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.networkx: 2.1 -> 2.2
Date: Sat, 27 Oct 2018 16:35:29 +0000
Message-ID: <49280.c433635385@nixpkgs.nixlore.dev>
In-Reply-To: <49280@nixpkgs.nixlore.dev>
References: <49280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49280#issuecomment-433635385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49280&attempt_id=ef000827-c968-4ed4-a216-02d33cd2caa7)

Attempted: python2Packages.networkx, python3Packages.networkx

Partial log (click to expand)
```
networkx.tests.test_relabel.TestRelabel.test_relabel_nodes_orderedgraph ... ok
networkx.tests.test_relabel.TestRelabel.test_relabel_selfloop ... ok
networkx.tests.test_relabel.TestRelabel.test_relabel_toposort ... ok

----------------------------------------------------------------------
Ran 3219 tests in 568.499s

OK (skipped=61)
/nix/store/8gy8g9ii95wl113kj74p5khdl44qz8bk-python2.7-networkx-2.2
/nix/store/p6wyhn0dk41g6r1kfx52jzi8mqk6irzl-python3.6-networkx-2.2
```
