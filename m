From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vboot: disable host autodetection
Date: Tue, 27 Feb 2018 16:05:41 +0000
Message-ID: <35846.c368929875@nixpkgs.nixlore.dev>
In-Reply-To: <35846@nixpkgs.nixlore.dev>
References: <35846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35846#issuecomment-368929875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35846&attempt_id=973a3391-86cf-4885-b2e6-92bcca8e7a2d)

Partial log (click to expand)
```
    CC            cgpt/cgpt_add.o
make: *** No rule to make target '/build/vboot_reference-8122e0b/build/host/arch/aarch64/lib/crossystem_arch.o', needed by '/build/vboot_reference-8122e0b/build/libvboot_util.a'.  Stop.
make: *** Waiting for unfinished jobs....
    CC            cgpt/cgpt_prioritize.o
    CC            cgpt/cgpt_common.o
    CC            futility/dump_kernel_config_lib.o
    CC            cgpt/cgpt_boot.o
    CC            cgpt/cgpt_repair.o
builder for '/nix/store/fz9r5rpd4viydqxcxm2zsa4znbjcpgh2-vboot_reference-20171023.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/fz9r5rpd4viydqxcxm2zsa4znbjcpgh2-vboot_reference-20171023.drv' failed
```
