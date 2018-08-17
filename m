From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.2.16 -> 10.2.17
Date: Fri, 17 Aug 2018 07:11:37 +0000
Message-ID: <45199.c413778598@nixpkgs.nixlore.dev>
In-Reply-To: <45199@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199#issuecomment-413778598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45199&attempt_id=32a350f9-e8b2-41e1-ac37-5a672ed98b46)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/galera_new_cluster: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/mariadb-service-convert: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/wsrep_sst_mysqldump: interpreter directive changed from "/bin/bash -ue" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash -ue"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/wsrep_sst_xtrabackup-v2: interpreter directive changed from "/bin/bash -ue" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash -ue"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/wsrep_sst_rsync: interpreter directive changed from "/bin/sh -ue" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh -ue"
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17/bin/wsrep_sst_mariabackup: interpreter directive changed from "/bin/bash -ue" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash -ue"
checking for references to /build in /nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17...
/nix/store/b2swk93dczz4yi5dxr03r71vig4c90j4-mariadb-10.2.17
```
