From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdma-core: 20.1 -> 21
Date: Sun, 18 Nov 2018 16:25:54 +0000
Message-ID: <50576.c439705340@nixpkgs.nixlore.dev>
In-Reply-To: <50576@nixpkgs.nixlore.dev>
References: <50576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50576#issuecomment-439705340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50576&attempt_id=c5b31187-a7f0-49bb-a20a-26af64653739)

Attempted: rdma-core

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21...
moving /nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/sbin/* to /nix/store/75qz48iyyd1igim7c07fw5hszfljiwma-rdma-core-21/bin
```
