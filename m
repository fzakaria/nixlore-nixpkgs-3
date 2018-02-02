From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendropy: init at 4.3.0
Date: Fri, 02 Feb 2018 20:52:53 +0000
Message-ID: <34533.c362703992@nixpkgs.nixlore.dev>
In-Reply-To: <34533@nixpkgs.nixlore.dev>
References: <34533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34533#issuecomment-362703992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34533&attempt_id=466cb06f-94b7-43e5-bd2a-3184d0cde877)

Partial log (click to expand)
```
test_colless_tree_imbalance2 (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok
test_gamma2 (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok
test_sackin_index (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok
test_treeness (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok

----------------------------------------------------------------------
Ran 829 tests in 538.029s

OK
error: build of ‘/nix/store/x0iqrgf8i4z931y69dmvzjps53r9yvx8-python3.6-DendroPy-4.3.0.drv’ failed
```
