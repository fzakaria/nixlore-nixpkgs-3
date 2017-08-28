From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.09
Date: Mon, 28 Aug 2017 21:39:45 +0000
Message-ID: <28643.c325490667@nixpkgs.nixlore.dev>
In-Reply-To: <28643@nixpkgs.nixlore.dev>
References: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643#issuecomment-325490667
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot figure out `nixpkgs.linuxPackages.pktgen.x86_64-linux`, got to this point and not sure what is wrong with the `Makefile`...
```
[...]
== common
  CC copyright_info.o
  CC port_config.o
  CC core_info.o
  CC cmdline_parse_args.o
  CC lscpu.o
  CC utils.o
  CC coremap.o
  CC _pcap.o
  CC cksum.o
  CC l2p.o
  CC pg_inet.o
  AR libcommon.a
  SYMLINK-FILE include/cksum.h
/nix/store/axldd4qjamb2c1lgi7d6k3s51qyy4610-bash-4.4-p12/bin/bash: /nix/store/4lqnmvmfaxy6bl279v5a3b05rjkzad6w-dpdk-17.05.1-4.9.45/buildtools/relpath.sh: No such file or directory
ln: '/tmp/nix-build-pktgen-3.4.0.drv-0/pktgen-3.4.0/lib/common/x86_64-native-linuxapp-gcc/include' and './include' are the same file
```
