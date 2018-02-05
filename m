From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendropy: init at 4.3.0
Date: Mon, 05 Feb 2018 23:38:41 +0000
Message-ID: <34533.c363258836@nixpkgs.nixlore.dev>
In-Reply-To: <34533@nixpkgs.nixlore.dev>
References: <34533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34533#issuecomment-363258836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34533&attempt_id=6c9e1c0c-6933-4949-b7d8-614afc57d029)

Partial log (click to expand)
```
test_gamma2 (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok
test_sackin_index (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok
test_treeness (dendropy.test.test_tree_calculations_and_metrics.TreeUnaryMetricsTest) ... ok

----------------------------------------------------------------------
Ran 829 tests in 513.991s

OK
/nix/store/s2mnwid4aamhma08qqc5mkpqd0kxw7pw-python2.7-DendroPy-4.3.0
/nix/store/3wh11zyq28p0mqx0c1yqsf094a1hzipi-python3.6-DendroPy-4.3.0
```
