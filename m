From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Tue, 17 Apr 2018 04:00:14 +0000
Message-ID: <38930.c381830387@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381830387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38930&attempt_id=89620cee-479b-4daf-956c-2db7f02ab9f0)

Attempted: qemu

Partial log (click to expand)
```
  CC      ppc-softmmu/hw/ppc/mpc8544ds.o
  CC      ppc-softmmu/hw/ppc/e500plat.o
  CC      ppc-softmmu/hw/ppc/mpc8544_guts.o
  CC      ppc-softmmu/hw/ppc/ppce500_spin.o
  CC      ppc-softmmu/hw/ppc/virtex_ml507.o
  CC      ppc-softmmu/target/ppc/cpu-models.o
  CC      ppc-softmmu/target/ppc/cpu.o
  CC      ppc-softmmu/target/ppc/translate.o
building of '/nix/store/shnl0r8hbxpz4iqm1xazi47z62wivlfa-qemu-2.11.1.drv' timed out after 3600 seconds
error: build of '/nix/store/shnl0r8hbxpz4iqm1xazi47z62wivlfa-qemu-2.11.1.drv' failed
```
