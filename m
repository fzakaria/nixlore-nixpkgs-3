From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: bundle kvm2 driver
Date: Sun, 24 Jun 2018 00:25:20 +0000
Message-ID: <41644.c399719526@nixpkgs.nixlore.dev>
In-Reply-To: <41644@nixpkgs.nixlore.dev>
References: <41644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41644#issuecomment-399719526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41644&attempt_id=f2c242aa-bbea-4815-abf0-d7abef54813b)

Attempted: minikube

Partial log (click to expand)
```
  CC      ppcemb-softmmu/tcg/tcg-op-gvec.o
  CC      ppcemb-softmmu/tcg/tcg-common.o
  CC      ppcemb-softmmu/tcg/optimize.o
  CC      ppcemb-softmmu/fpu/softfloat.o
  CC      ppcemb-softmmu/disas.o
  GEN     ppcemb-softmmu/gdbstub-xml.c
  CC      ppc64-softmmu/tcg/tcg-op.o
building of '/nix/store/454xw6f26wpxv725hfjx4jwjxgx6kyl2-qemu-2.12.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/x7d8rryi5ngyy8dvf3569xyjj380mh2d-minikube-0.27.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x7d8rryi5ngyy8dvf3569xyjj380mh2d-minikube-0.27.0.drv' failed
```
