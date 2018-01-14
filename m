From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.5 -> 2.9.7 (fixes CVE-2017-15412)
Date: Sun, 14 Jan 2018 00:51:24 +0000
Message-ID: <33845.r88670875@nixpkgs.nixlore.dev>
In-Reply-To: <33845@nixpkgs.nixlore.dev>
References: <33845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33845#pullrequestreview-88670875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
cannot build derivation '/nix/store/hnl3z3svmfa941pvwjk10k9dwbh783fq-bison-3.0.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8b2b5h37c279g8fnnj6aawn1nnmhi1h7-openssl-1.0.2n.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8lxsj7739mda9y9mwbk8mk98d9anssyp-flex-2.6.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ki3vscmprmxy91i5q486z89ycq318cxb-bootstrap_cmds-dev-tools-7.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/k2hslvyqr6bzmlljn6vvxpps3z3k8lnl-xnu-osx-10.11.6.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/2kc0yi2r2xklxkjihs9psm9k0g7j09w9-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4cdg9p8rsgf8zyy375bakv6b1413r0mh-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/cjkhb2x4j8m6787s40cszy7mz0m1j5aa-python-2.7.14.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/vpqkbpg6y5h80shsq7pbfal7yn8pbprj-libxml2-2.9.7.drv': 3 dependencies couldn't be built
error: build of '/nix/store/vpqkbpg6y5h80shsq7pbfal7yn8pbprj-libxml2-2.9.7.drv' failed
```
