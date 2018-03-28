From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svn-all-fast-export: update patch
Date: Wed, 28 Mar 2018 03:54:15 +0000
Message-ID: <37951.c376753014@nixpkgs.nixlore.dev>
In-Reply-To: <37951@nixpkgs.nixlore.dev>
References: <37951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37951#issuecomment-376753014
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37951&attempt_id=cb38bb81-53ff-4f05-8b5b-6c900022317e)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
  CC       BinaryHeap.lo
cc1: warning: /nix/store/ayhcx6l42y0gk5b65jnisjlxv9zjqzv6-graphviz-2.40.1/include: No such file or directory [-Wmissing-include-dirs]
building of '/nix/store/i726d9xsv8rd402z3a8zcxf11x9rxxrp-graphviz-2.40.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/lwbj596y07w1532y3av4zfgb9mjrgzvy-vala-0.40.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3f7j728nm1b1am0cfmxnbac1797mdn2v-dconf-0.28.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bybziv8w3cc8y30r9gsgbib25hgpd96g-qtbase-5.10.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3wz89k8xvv6y7pkd511xiglni53zbc54-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w911a03lpbv5j09m97b5g9vj8dwikm6r-qttools-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/83kyb4in1hs1zc7arnx2hw1g3mc8qg60-svn-all-fast-export-1.0.11.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/83kyb4in1hs1zc7arnx2hw1g3mc8qg60-svn-all-fast-export-1.0.11.drv' failed
```
