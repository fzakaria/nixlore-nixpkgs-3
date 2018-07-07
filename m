From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zookeeper: server fixes
Date: Sat, 07 Jul 2018 09:53:00 +0000
Message-ID: <43136.c403203898@nixpkgs.nixlore.dev>
In-Reply-To: <43136@nixpkgs.nixlore.dev>
References: <43136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43136#issuecomment-403203898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43136&attempt_id=dd7dff27-6ac2-4487-ae41-2b4b9f21e501)

Attempted: zookeeper

Partial log (click to expand)
```
unpacking source archive /nix/store/17m02fq48gkyhrshrwm2c3lip9lk0pdr-zookeeper-3.4.12.tar.gz
source root is zookeeper-3.4.12
setting SOURCE_DATE_EPOCH to timestamp 1522125433 of file zookeeper-3.4.12/dist-maven/zookeeper-3.4.12-tests.jar.sha1.asc
installing
patching script interpreter paths in /nix/store/15qv6af3l68jvfs0292bk9dr58g0q4ls-zookeeper-3.4.12/bin
/nix/store/15qv6af3l68jvfs0292bk9dr58g0q4ls-zookeeper-3.4.12/bin/zkCli.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/15qv6af3l68jvfs0292bk9dr58g0q4ls-zookeeper-3.4.12/bin/zkCleanup.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/15qv6af3l68jvfs0292bk9dr58g0q4ls-zookeeper-3.4.12/bin/zkEnv.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/15qv6af3l68jvfs0292bk9dr58g0q4ls-zookeeper-3.4.12/bin/zkServer.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/15qv6af3l68jvfs0292bk9dr58g0q4ls-zookeeper-3.4.12
```
