From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 20 -> 20.1
Date: Tue, 23 Oct 2018 20:38:41 +0000
Message-ID: <48915.c432410562@nixpkgs.nixlore.dev>
In-Reply-To: <48915@nixpkgs.nixlore.dev>
References: <48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48915#issuecomment-432410562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48915&attempt_id=7c637869-8108-419f-a825-fc799e68a98c)

Attempted: rdma-core

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1...
moving /nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/sbin/* to /nix/store/v56d9dckalv3qv08knn8f3rhnfqk3mr5-rdma-core-20.1/bin
```
