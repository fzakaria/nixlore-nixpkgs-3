From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 17.1 -> 19
Date: Wed, 11 Jul 2018 19:26:55 +0000
Message-ID: <43357.c404283375@nixpkgs.nixlore.dev>
In-Reply-To: <43357@nixpkgs.nixlore.dev>
References: <43357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43357#issuecomment-404283375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43357&attempt_id=8e1d5f62-08eb-4842-a888-c1c999f8f10a)

Attempted: rdma-core

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/vawc9a89l53mf05yq0k1910q7dakd99w-perl-5.24.3/bin/perl"
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /tmp/nix-build-rdma-core-19.drv-0 in /nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19...
moving /nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/sbin/* to /nix/store/cgcskv85jpg98fxcjbkhm6s0mlf6k3h8-rdma-core-19/bin
```
