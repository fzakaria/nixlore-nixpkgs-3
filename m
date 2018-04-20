From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add separate output "ga" for qemu-ga guest agent
Date: Fri, 20 Apr 2018 10:25:10 +0000
Message-ID: <39212.c383054575@nixpkgs.nixlore.dev>
In-Reply-To: <39212@nixpkgs.nixlore.dev>
References: <39212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39212#issuecomment-383054575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39212&attempt_id=4d00acf3-fcff-4098-9248-39318631b27e)

Attempted: qemu

Partial log (click to expand)
```
  CCAS    ppc64-linux-user/linux-user/safe-syscall.o
  CC      ppc64-linux-user/target/ppc/cpu-models.o
  CC      ppc64-linux-user/target/ppc/cpu.o
  CC      ppc64-linux-user/target/ppc/translate.o
  CC      ppc64abi32-linux-user/target/ppc/timebase_helper.o
  CC      ppc64abi32-linux-user/target/ppc/misc_helper.o
  CC      xtensaeb-softmmu/hw/xtensa/pic_cpu.o
  CC      xtensaeb-softmmu/hw/xtensa/sim.o
building of '/nix/store/c3fcbdapn1p5s0kpd3xzxkgx9vkihwhz-qemu-2.11.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/c3fcbdapn1p5s0kpd3xzxkgx9vkihwhz-qemu-2.11.1.drv' failed
```
