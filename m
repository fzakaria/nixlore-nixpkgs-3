From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bareos: 15.2.4 -> 17.2.5
Date: Thu, 08 Mar 2018 01:50:34 +0000
Message-ID: <36470.c371350306@nixpkgs.nixlore.dev>
In-Reply-To: <36470@nixpkgs.nixlore.dev>
References: <36470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36470#issuecomment-371350306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36470&attempt_id=3af56d8e-6eab-4191-8ecb-21b6e78ec228)

Partial log (click to expand)
```
 }
 ^
make: *** [Makefile:1835: db/repair.o] Error 1
make: *** [Makefile:1835: db/internal_stats.o] Error 1
make: *** [Makefile:1835: db/db_iter.o] Error 1
make: *** [Makefile:1835: db/compaction_job.o] Error 1
builder for '/nix/store/68kj37l301pdx9v93c9mlw4bb01g6zyb-rocksdb-5.10.3.drv' failed with exit code 2
cannot build derivation '/nix/store/bihrjm6z62cn009hh3gn7c0z2x72svnn-ceph-12.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yb6p381q8387qz6bwlfm4ng8g95xhp0m-bareos-17.2.5.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yb6p381q8387qz6bwlfm4ng8g95xhp0m-bareos-17.2.5.drv' failed
```
