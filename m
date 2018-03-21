From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 17 -> 17.1
Date: Wed, 21 Mar 2018 09:45:10 +0000
Message-ID: <37545.c374881258@nixpkgs.nixlore.dev>
In-Reply-To: <37545@nixpkgs.nixlore.dev>
References: <37545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37545#issuecomment-374881258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37545&attempt_id=e756c347-ffcb-4cc4-9d75-c83fb967b585)

Attempted: rdma-core

Partial log (click to expand)
```
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-rdma-core-17.1.drv-0 in /nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1...
moving /nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/sbin/* to /nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1/bin
/nix/store/2c9wjl45czzxkjdg6gggnqz19jky6ml6-rdma-core-17.1
```
