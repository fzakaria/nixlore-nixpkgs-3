From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdma-core: 20.1 -> 21
Date: Sun, 18 Nov 2018 16:09:25 +0000
Message-ID: <50576.c439704121@nixpkgs.nixlore.dev>
In-Reply-To: <50576@nixpkgs.nixlore.dev>
References: <50576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50576#issuecomment-439704121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50576&attempt_id=7e29f92d-1431-44a2-b570-195a45a180e9)

Attempted: openmpi, infiniband-diags, opensm

Partial log (click to expand)
```
/nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0/bin/ibstatus: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0/bin/check_lft_balance.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0/bin/dump_mfts.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0/bin/ibidsverify.pl: interpreter directive changed from "/usr/bin/perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0...
wrapping /nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0/bin/ibfindnodesusing.pl
wrapping /nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0/bin/ibidsverify.pl
/nix/store/h624lzajj9c7dgsqyhbrlj05qwwp4mi2-openmpi-3.1.3
/nix/store/br2n0p3rg5a924fg9xhc27hg4gqy40kk-infiniband-diags-2.1.0
/nix/store/ylhz0zkjx0a01wzi84451qwzgpsl64kx-opensm-3.3.21
```
