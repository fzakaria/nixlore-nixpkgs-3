From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 20 -> 20.1
Date: Tue, 23 Oct 2018 21:48:26 +0000
Message-ID: <48915.c432433299@nixpkgs.nixlore.dev>
In-Reply-To: <48915@nixpkgs.nixlore.dev>
References: <48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48915#issuecomment-432433299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48915&attempt_id=ac3caffa-94dc-4c0d-b8d2-b4fba137f379)

Attempted: openmpi, infiniband-diags, opensm

Partial log (click to expand)
```
/nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0/bin/ibstatus: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0/bin/check_lft_balance.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0/bin/dump_mfts.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0/bin/ibidsverify.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0...
wrapping /nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0/bin/ibfindnodesusing.pl
wrapping /nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0/bin/ibidsverify.pl
/nix/store/78ha1wzibnfyh1j30ad8l8c9gn0qyxr4-openmpi-3.1.2
/nix/store/vi8m76i4m45s0m184ywj3bksrnslqspk-infiniband-diags-2.1.0
/nix/store/rd24pfy3pk9lsvjdgiyhfvxy8n7rjbas-opensm-3.3.21
```
