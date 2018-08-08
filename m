From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.4.12 -> 3.4.13
Date: Wed, 08 Aug 2018 03:52:27 +0000
Message-ID: <44660.c411275967@nixpkgs.nixlore.dev>
In-Reply-To: <44660@nixpkgs.nixlore.dev>
References: <44660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44660#issuecomment-411275967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44660&attempt_id=a003f040-b916-4bc1-8659-4d23c0e1ed39)

Attempted: zookeeper

Partial log (click to expand)
```
unpacking source archive /nix/store/3gv8v5ma5hhb9gclq18z99g3f0j4zyn2-zookeeper-3.4.13.tar.gz
source root is zookeeper-3.4.13
setting SOURCE_DATE_EPOCH to timestamp 1530402044 of file zookeeper-3.4.13/dist-maven/zookeeper-3.4.13.pom.asc
installing
patching script interpreter paths in /nix/store/fygjrjj5isl7n52srvz9ccjcnjjllkbs-zookeeper-3.4.13/bin
/nix/store/fygjrjj5isl7n52srvz9ccjcnjjllkbs-zookeeper-3.4.13/bin/zkServer.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/fygjrjj5isl7n52srvz9ccjcnjjllkbs-zookeeper-3.4.13/bin/zkCli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/fygjrjj5isl7n52srvz9ccjcnjjllkbs-zookeeper-3.4.13/bin/zkEnv.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/fygjrjj5isl7n52srvz9ccjcnjjllkbs-zookeeper-3.4.13/bin/zkCleanup.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
/nix/store/fygjrjj5isl7n52srvz9ccjcnjjllkbs-zookeeper-3.4.13
```
