From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: fix missing include
Date: Mon, 26 Mar 2018 21:50:41 +0000
Message-ID: <37892.c376323715@nixpkgs.nixlore.dev>
In-Reply-To: <37892@nixpkgs.nixlore.dev>
References: <37892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37892#issuecomment-376323715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37892&attempt_id=77c96ee1-e101-4b1d-8f8e-5ce626c4652b)

Attempted: virglrenderer, qemu_test

Partial log (click to expand)
```
  CC       nv50/nv84_video_bsp.lo
  CC       nv50/nv84_video.lo
building of '/nix/store/xg57f89b779j57s18rgzgyv2gdq81jj6-mesa-noglu-17.3.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ra732k6y8cwvy931jqndqrcfs6y8v859-libGL-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aq7lbl037fb8v1ribb5rff3lnzmjsfn5-SDL2-2.0.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5pya976gzznj74h0xf6awjnx6h9ff4yc-epoxy-1.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z1mck7xclc5ka046b4dlhnay6z37arb6-glu-9.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4sr007r3j2dd6mgyh94zg8djrv55gvrk-virglrenderer-0.6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g02fcf0d7ni3nvyb41qaic99i65w44fg-qemu-host-cpu-only-for-vm-tests-2.11.1.drv': 5 dependencies couldn't be built
error: build of '/nix/store/4sr007r3j2dd6mgyh94zg8djrv55gvrk-virglrenderer-0.6.0.drv', '/nix/store/g02fcf0d7ni3nvyb41qaic99i65w44fg-qemu-host-cpu-only-for-vm-tests-2.11.1.drv' failed
```
