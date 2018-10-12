From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: enable smartcard support
Date: Fri, 12 Oct 2018 20:22:23 +0000
Message-ID: <48282.c429451402@nixpkgs.nixlore.dev>
In-Reply-To: <48282@nixpkgs.nixlore.dev>
References: <48282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48282#issuecomment-429451402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48282&attempt_id=67101c3c-d30f-46e1-9755-ba4c97a897ca)

Attempted: libcacard, qemu, spice

Partial log (click to expand)
```
  CC      mips64el-softmmu/hw/9pfs/virtio-9p-device.o
  CC      mips64el-softmmu/hw/block/virtio-blk.o
  CC      mips64el-softmmu/hw/block/vhost-user-blk.o
  CC      mips64el-softmmu/hw/block/dataplane/virtio-blk.o
  CC      mips64el-softmmu/hw/char/virtio-serial-bus.o
  CC      mips64el-softmmu/hw/core/generic-loader.o
  CC      mips64el-softmmu/hw/core/null-machine.o
  CC      mips64el-softmmu/hw/display/vga.o
building of '/nix/store/ivvyrwikjv234h9c8hwaxg7i1k8irx5y-qemu-3.0.0.drv' timed out after 3600 seconds
error: build of '/nix/store/ivvyrwikjv234h9c8hwaxg7i1k8irx5y-qemu-3.0.0.drv' failed
```
