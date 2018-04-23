From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix darwin build
Date: Mon, 23 Apr 2018 23:39:35 +0000
Message-ID: <39390.c383756165@nixpkgs.nixlore.dev>
In-Reply-To: <39390@nixpkgs.nixlore.dev>
References: <39390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39390#issuecomment-383756165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39390&attempt_id=823d3a26-3b7f-43cc-a9cd-65b2bffb0bb9)

Attempted: qemu

Partial log (click to expand)
```
  CC      i386-softmmu/hw/display/vga.o
  CC      xtensaeb-softmmu/target/xtensa/helper.o
  CC      xtensaeb-softmmu/target/xtensa/cpu.o
  CC      mips64-softmmu/hw/misc/mmio_interface.o
  CCAS    ppc64abi32-linux-user/linux-user/safe-syscall.o
  GEN     trace/generated-helpers.c
  CC      ppc64abi32-linux-user/target/ppc/cpu-models.o
  CC      xtensaeb-softmmu/target/xtensa/gdbstub.o
building of '/nix/store/zwr69avmfpdjj7r5lich5xlc42ir4394-qemu-2.11.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/zwr69avmfpdjj7r5lich5xlc42ir4394-qemu-2.11.1.drv' failed
```
