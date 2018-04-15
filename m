From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sun, 15 Apr 2018 23:03:11 +0000
Message-ID: <38930.c381445246@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381445246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38930&attempt_id=80d9db0a-26f7-4963-84a6-4fcf68ebb092)

Attempted: qemu

Partial log (click to expand)
```
  CC      ppc-linux-user/target/ppc/cpu-models.o
  CC      mipsel-linux-user/linux-user/strace.o
  CC      or1k-softmmu/target/openrisc/gdbstub.o
  CC      mips-linux-user/target/mips/lmi_helper.o
  CC      aarch64-softmmu/hw/display/virtio-gpu.o
  CC      ppc-softmmu/hw/virtio/virtio.o
  CC      mips-linux-user/target/mips/helper.o
  CC      hppa-linux-user/target/hppa/helper.o
building of '/nix/store/scski0wi610bq7srckycxkds9b41z1l1-qemu-2.11.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/scski0wi610bq7srckycxkds9b41z1l1-qemu-2.11.1.drv' failed
```
