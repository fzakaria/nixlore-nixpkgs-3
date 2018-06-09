From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 20:32:45 +0000
Message-ID: <41767.c395996697@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767#issuecomment-395996697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41767&attempt_id=99e08ce8-2f7f-46d8-8411-2a494c59f313)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
remote: Total 256 (delta 37), reused 75 (delta 1), pack-reused 0
Receiving objects: 100% (256/256), 747.21 KiB | 8.30 MiB/s, done.
Resolving deltas: 100% (37/37), done.
From https://github.com/MariaDB/mariadb-connector-c
 * tag               v_2.3.5    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/a0ihp2636656j51qd707f8k4g9knfgz9-mariadb-connector-c' with sha256 hash '12ppc1rkykm1x61pavmprmbis3zccr8kwcygpdkzw8dmryzz4n4q' instead of the expected hash '1qk7yw91h7fg91yb53hq0h3gd5bkhg02djgc1lj94hyiss0mwk5v'
cannot build derivation '/nix/store/s23q3h8hmaliyapfbhylapi3wzlcddg8-mariadb-connector-c-2.3.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s23q3h8hmaliyapfbhylapi3wzlcddg8-mariadb-connector-c-2.3.5.drv' failed
```
