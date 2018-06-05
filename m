From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.14 -> 10.2.15
Date: Tue, 05 Jun 2018 21:48:56 +0000
Message-ID: <41497.c394871762@nixpkgs.nixlore.dev>
In-Reply-To: <41497@nixpkgs.nixlore.dev>
References: <41497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41497#issuecomment-394871762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41497&attempt_id=40d7a63f-2ebd-4fbe-ac88-2d388e8cf4f7)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/galera_new_cluster: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/mariadb-service-convert: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/wsrep_sst_mysqldump: interpreter directive changed from "/bin/bash -ue" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash -ue"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/wsrep_sst_xtrabackup-v2: interpreter directive changed from "/bin/bash -ue" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash -ue"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/wsrep_sst_rsync: interpreter directive changed from "/bin/sh -ue" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh -ue"
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15/bin/wsrep_sst_mariabackup: interpreter directive changed from "/bin/bash -ue" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash -ue"
checking for references to /build in /nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15...
/nix/store/i16kkz8jcw9bl9dw41w9h0b57xmj2b57-mariadb-10.2.15
```
