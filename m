From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: sign kernel modules; add security.enforceModuleSignature option
Date: Thu, 03 May 2018 15:03:03 +0000
Message-ID: <39286.c386326914@nixpkgs.nixlore.dev>
In-Reply-To: <39286@nixpkgs.nixlore.dev>
References: <39286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39286#issuecomment-386326914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39286&attempt_id=1c44aba9-9897-4856-920f-11a65b29726a)

Attempted: tests.kernel-signed-modules

Partial log (click to expand)
```
zsmalloc               28672  1 zram
dm_mod                143360  0
dax                    24576  1 dm_mod
virtio_rng             16384  0
rng_core               24576  1 virtio_rng
zram                   28672  0
zsmalloc               28672  1 zram
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/51ds279md5q14c1cg4hl9q3wdv4lag5d-vm-test-run-kernel-signed-modules
```
