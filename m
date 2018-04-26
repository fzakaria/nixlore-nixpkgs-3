From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: 2.11.1 -> 2.12.0
Date: Thu, 26 Apr 2018 01:01:39 +0000
Message-ID: <39513.c384479811@nixpkgs.nixlore.dev>
In-Reply-To: <39513@nixpkgs.nixlore.dev>
References: <39513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39513#issuecomment-384479811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39513&attempt_id=f5080537-3818-4871-9dca-bae034e76f84)

Attempted: qemu

Partial log (click to expand)
```
  CC      s390x-linux-user/target/s390x/gdbstub.o
  CC      s390x-linux-user/target/s390x/interrupt.o
  GEN     trace/generated-helpers.c
  CC      m68k-linux-user/trace/control-target.o
  CC      mips64-softmmu/hw/misc/ivshmem.o
  CC      aarch64-linux-user/target/arm/op_helper.o
  CC      mips64-softmmu/hw/misc/mips_cmgcr.o
  CC      i386-linux-user/target/i386/kvm-stub.o
building of '/nix/store/0b40bcnsajj0a75il9x5i3161xbpmpwc-qemu-2.12.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/0b40bcnsajj0a75il9x5i3161xbpmpwc-qemu-2.12.0.drv' failed
```
