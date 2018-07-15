From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.15 -> 10.2.16
Date: Sun, 15 Jul 2018 22:18:38 +0000
Message-ID: <43582.c405122738@nixpkgs.nixlore.dev>
In-Reply-To: <43582@nixpkgs.nixlore.dev>
References: <43582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43582#issuecomment-405122738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43582&attempt_id=57835edd-b21c-4a24-a5c6-0609746f91f9)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/galera_new_cluster: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/mariadb-service-convert: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/wsrep_sst_mysqldump: interpreter directive changed from "/bin/bash -ue" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -ue"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/wsrep_sst_xtrabackup-v2: interpreter directive changed from "/bin/bash -ue" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -ue"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/wsrep_sst_rsync: interpreter directive changed from "/bin/sh -ue" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh -ue"
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16/bin/wsrep_sst_mariabackup: interpreter directive changed from "/bin/bash -ue" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -ue"
checking for references to /build in /nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16...
/nix/store/n8hlzh37bjzks89663m38c9qsi2yav9r-mariadb-10.2.16
```
