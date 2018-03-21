From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 17 -> 17.1
Date: Wed, 21 Mar 2018 09:45:30 +0000
Message-ID: <37545.c374881365@nixpkgs.nixlore.dev>
In-Reply-To: <37545@nixpkgs.nixlore.dev>
References: <37545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37545#issuecomment-374881365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37545&attempt_id=e2659041-463f-47fe-9db3-313c1f11b7db)

Attempted: rdma-core

Partial log (click to expand)
```
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1...
moving /nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/sbin/* to /nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1/bin
/nix/store/7clmggh9zycg1jynn26l1d0v35j5fx19-rdma-core-17.1
```
