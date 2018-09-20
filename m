From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 19 -> 20
Date: Thu, 20 Sep 2018 12:37:03 +0000
Message-ID: <46969.c423166857@nixpkgs.nixlore.dev>
In-Reply-To: <46969@nixpkgs.nixlore.dev>
References: <46969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46969#issuecomment-423166857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46969&attempt_id=56efaf69-fdcc-41f9-8a46-ebdf7c1cc665)

Attempted: rdma-core

Partial log (click to expand)
```
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20...
moving /nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/sbin/* to /nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20/bin
/nix/store/nwsia9jrffilaxk2c5k8vpj24mcsxps1-rdma-core-20
```
