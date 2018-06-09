From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 21:54:32 +0000
Message-ID: <41767.c396001322@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767#issuecomment-396001322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41767&attempt_id=48e866df-1cca-452e-a55d-a918cf953fd8)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/wsrep_sst_mysqldump: interpreter directive changed from "/bin/bash -ue" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash -ue"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/wsrep_sst_rsync: interpreter directive changed from "/bin/sh -ue" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh -ue"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/wsrep_sst_xtrabackup: interpreter directive changed from "/bin/bash -ue" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash -ue"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/wsrep_sst_xtrabackup-v2: interpreter directive changed from "/bin/bash -ue" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash -ue"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/wsrep_sst_mariabackup: interpreter directive changed from "/bin/bash -ue" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash -ue"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/mariadb-service-convert: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/galera_new_cluster: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/bin/galera_recovery: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15/etc/mysql/init.d/mysql: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15...
```
