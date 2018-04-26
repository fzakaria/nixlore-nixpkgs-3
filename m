From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: 2.11.1 -> 2.12.0
Date: Thu, 26 Apr 2018 18:19:23 +0000
Message-ID: <39513.c384740306@nixpkgs.nixlore.dev>
In-Reply-To: <39513@nixpkgs.nixlore.dev>
References: <39513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39513#issuecomment-384740306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39513&attempt_id=8e64fb35-034e-4c3a-94b7-467b3ca4d7f2)

Attempted: qemu

Partial log (click to expand)
```
  CC      x86_64-linux-user/linux-user/main.o
  CC      tilegx-linux-user/linux-user/strace.o
  CC      riscv64-softmmu/accel/tcg/translate-all.o
  CC      arm-linux-user/linux-user/uname.o
  CC      mips64-softmmu/hw/block/virtio-blk.o
  CC      xtensa-softmmu/hw/net/rocker/qmp-norocker.o
  CC      mips-linux-user/accel/tcg/user-exec.o
  CC      mips-softmmu/dump.o
building of '/nix/store/0b40bcnsajj0a75il9x5i3161xbpmpwc-qemu-2.12.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/0b40bcnsajj0a75il9x5i3161xbpmpwc-qemu-2.12.0.drv' failed
```
