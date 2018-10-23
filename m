From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 20 -> 20.1
Date: Tue, 23 Oct 2018 22:39:25 +0000
Message-ID: <48915.c432447313@nixpkgs.nixlore.dev>
In-Reply-To: <48915@nixpkgs.nixlore.dev>
References: <48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48915#issuecomment-432447313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48915&attempt_id=f2cee64e-a713-498f-b121-e4f0ade1c9f9)

Attempted: rdma-core

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/sbin/srp_daemon.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/bin/rxe_cfg: interpreter directive changed from "/usr/bin/perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/libexec/srp_daemon/start_on_all_ports: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/libexec/truescale-serdes.cmds: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/etc/init.d/srpd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/etc/init.d/iwpmd: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/etc/init.d/ibacm: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1...
moving /nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/sbin/* to /nix/store/axw4hgmn28dy1xq229yizrl84j1vwzkj-rdma-core-20.1/bin
```
