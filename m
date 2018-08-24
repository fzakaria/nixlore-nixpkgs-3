From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 2.12.1 -> 3.0.0
Date: Fri, 24 Aug 2018 06:41:50 +0000
Message-ID: <45544.c415666882@nixpkgs.nixlore.dev>
In-Reply-To: <45544@nixpkgs.nixlore.dev>
References: <45544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45544#issuecomment-415666882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45544&attempt_id=33cc6b6c-0fe7-48f6-870b-6989c35cfb8e)

Attempted: qemu

Partial log (click to expand)
```
  CC      s390x-linux-user/linux-user/signal.o
  CC      ppc64le-linux-user/linux-user/ppc/signal.o
  CC      arm-linux-user/linux-user/arm/nwfpe/extended_cpdo.o
  CC      mips-linux-user/target/mips/translate.o
  CC      ppc-softmmu/migration/ram.o
  CC      riscv32-linux-user/linux-user/main.o
  CCAS    aarch64-linux-user/linux-user/safe-syscall.o
  CC      aarch64-linux-user/linux-user/aarch64/signal.o
building of '/nix/store/5qmj5fszf9labg9r1h9vkdrx848nnjr2-qemu-3.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/5qmj5fszf9labg9r1h9vkdrx848nnjr2-qemu-3.0.0.drv' failed
```
