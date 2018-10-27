From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.networkx: 2.1 -> 2.2
Date: Sat, 27 Oct 2018 16:25:55 +0000
Message-ID: <49280.c433634662@nixpkgs.nixlore.dev>
In-Reply-To: <49280@nixpkgs.nixlore.dev>
References: <49280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49280#issuecomment-433634662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49280&attempt_id=d17994c8-1c95-48f7-adcb-4767365bb0b7)

Attempted: python2Packages.networkx, python3Packages.networkx

Partial log (click to expand)
```
networkx.tests.test_relabel.TestRelabel.test_relabel_nodes_multidigraph ... ok
networkx.tests.test_relabel.TestRelabel.test_relabel_nodes_multigraph ... ok
networkx.tests.test_relabel.TestRelabel.test_relabel_nodes_orderedgraph ... ok
networkx.tests.test_relabel.TestRelabel.test_relabel_selfloop ... ok
networkx.tests.test_relabel.TestRelabel.test_relabel_toposort ... ok

----------------------------------------------------------------------
Ran 3219 tests in 181.284s

OK (skipped=61)
```
