From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Thu, 07 Jun 2018 20:43:32 +0000
Message-ID: <41644.c395558363@nixpkgs.nixlore.dev>
In-Reply-To: <41644@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#issuecomment-395558363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41644&attempt_id=6fc68b34-79a7-4f86-a70c-92eb5693a09f)

Attempted: minikube

Partial log (click to expand)
```
  GEN     trace/generated-helpers.c
  CCAS    aarch64_be-linux-user/linux-user/safe-syscall.o
  CC      sh4eb-softmmu/accel/stubs/kvm-stub.o
  CC      ppc-linux-user/accel/tcg/translator.o
  CC      sh4eb-softmmu/accel/tcg/tcg-all.o
  CC      aarch64_be-linux-user/linux-user/flatload.o
  CC      sh4eb-softmmu/accel/tcg/cputlb.o
building of '/nix/store/biyy06fp0nylgjdj5ngxj6azx88kf31y-qemu-2.12.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/naqid2i9h9inq7m66vypmipsmpghpky8-minikube-0.27.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/naqid2i9h9inq7m66vypmipsmpghpky8-minikube-0.27.0.drv' failed
```
