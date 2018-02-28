From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 16.1 -> 17
Date: Wed, 28 Feb 2018 11:04:36 +0000
Message-ID: <35694.c369205468@nixpkgs.nixlore.dev>
In-Reply-To: <35694@nixpkgs.nixlore.dev>
References: <35694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35694#issuecomment-369205468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35694&attempt_id=6854b6ad-992d-4c99-8763-6401e2ab36c2)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-rdma-core-17.drv-0 in /nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17...
moving /nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/sbin/* to /nix/store/p4ld4ccxx1kj5b8nx3w34ipyy13g1pqh-rdma-core-17/bin
```
