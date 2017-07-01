From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Sat, 01 Jul 2017 08:40:12 +0000
Message-ID: <26584.c312419617@nixpkgs.nixlore.dev>
In-Reply-To: <26584@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#issuecomment-312419617
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) ‘/nix/store/iacv2xfysaw35m1vkr0fnwc01dlpda0d-blackmagic-1.6.1’
unpacking sources
unpacking source archive /nix/store/zrz1qhakcin1qw6ss8glr5g6zk9i659k-blackmagic-d3a8f27fdbf952194e8fc5ce9b2fc9bcef7c545c-src
source root is blackmagic-d3a8f27fdbf952194e8fc5ce9b2fc9bcef7c545c-src
patching sources
configuring
no configure script, doing nothing
building
make: Entering directory '/build/blackmagic-d3a8f27fdbf952194e8fc5ce9b2fc9bcef7c545c-src/libopencm3'
  GENHDR  include/libopencm3/stm32/l1/irq.json
/bin/sh: ./scripts/irq2nvic_h: /usr/bin/env: bad interpreter: No such file or directory
make: *** [Makefile:56: include/libopencm3/stm32/l1/irq.json.genhdr] Error 126
make: Leaving directory '/build/blackmagic-d3a8f27fdbf952194e8fc5ce9b2fc9bcef7c545c-src/libopencm3'

builder for ‘/nix/store/jbrsd8s5lrribi01hg1vp3v12h8lz6h2-blackmagic-1.6.1.drv’ failed with exit code 2
error: build of ‘/nix/store/jbrsd8s5lrribi01hg1vp3v12h8lz6h2-blackmagic-1.6.1.drv’ failed

```
