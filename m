From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: 2.11.1 -> 2.12.0
Date: Thu, 26 Apr 2018 17:19:18 +0000
Message-ID: <39513.c384720630@nixpkgs.nixlore.dev>
In-Reply-To: <39513@nixpkgs.nixlore.dev>
References: <39513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39513#issuecomment-384720630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39513&attempt_id=f2089f62-a3c1-4edf-9827-12f19bd27c8f)

Attempted: qemu

Partial log (click to expand)
```
  CC      arm-softmmu/gdbstub.o
  CC      microblazeel-linux-user/target/microblaze/gdbstub.o
  CC      sh4-linux-user/trace/control-target.o
  CC      or1k-linux-user/linux-user/uname.o
  CC      sh4eb-softmmu/hw/char/sh_serial.o
  CC      cris-softmmu/migration/ram.o
  CC      ppc64-softmmu/migration/ram.o
  CC      riscv64-linux-user/target/riscv/op_helper.o
building of '/nix/store/0b40bcnsajj0a75il9x5i3161xbpmpwc-qemu-2.12.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/0b40bcnsajj0a75il9x5i3161xbpmpwc-qemu-2.12.0.drv' failed
```
