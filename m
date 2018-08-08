From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.4.12 -> 3.4.13
Date: Wed, 08 Aug 2018 03:52:30 +0000
Message-ID: <44660.c411275973@nixpkgs.nixlore.dev>
In-Reply-To: <44660@nixpkgs.nixlore.dev>
References: <44660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44660#issuecomment-411275973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44660&attempt_id=341a26cf-e95c-4783-b0fa-3adb9a4cd2cb)

Attempted: zookeeper

Partial log (click to expand)
```
unpacking source archive /nix/store/3gv8v5ma5hhb9gclq18z99g3f0j4zyn2-zookeeper-3.4.13.tar.gz
source root is zookeeper-3.4.13
setting SOURCE_DATE_EPOCH to timestamp 1530402044 of file zookeeper-3.4.13/dist-maven/zookeeper-3.4.13.pom.asc
installing
patching script interpreter paths in /nix/store/szsmxylpajcifjfsfpk032fi26f07lps-zookeeper-3.4.13/bin
/nix/store/szsmxylpajcifjfsfpk032fi26f07lps-zookeeper-3.4.13/bin/zkCli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/szsmxylpajcifjfsfpk032fi26f07lps-zookeeper-3.4.13/bin/zkServer.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/szsmxylpajcifjfsfpk032fi26f07lps-zookeeper-3.4.13/bin/zkCleanup.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/szsmxylpajcifjfsfpk032fi26f07lps-zookeeper-3.4.13/bin/zkEnv.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/szsmxylpajcifjfsfpk032fi26f07lps-zookeeper-3.4.13
```
