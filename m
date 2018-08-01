From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 18:55:49 +0000
Message-ID: <44308.c409684309@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409684309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=aae501c0-8c70-40ac-81d0-ba0d414197b2)

Attempted: libapparmor, libgcrypt, libtasn1, llvm, lzip

Partial log (click to expand)
```
  /nix/store/766ysnal54x46cc8pciwz3k58mdl5zms-e2fsprogs-1.44.3.drv
  /nix/store/yy901dq2wzg8zlcd3ars5a6fpjawj3si-libarchive-3.3.2.drv
  /nix/store/qgk2kq4zf20l0fpxh1zrf001xjn2h7jz-cmake-3.11.2.drv
  /nix/store/xyv5xc2sl4px8r9hlzg3qzg7y9rcrs79-llvm-5.0.2.drv
waiting for locks or build slots...
/nix/store/4f33i5440pck8gm0kzrrj2xkhlv3c2lv-libapparmor-2.12.0
/nix/store/xxvmr0g07365x1qf3c63js5jmww69f5z-libgcrypt-1.8.3
/nix/store/x2kvwzr2s5a8k37mshi9xc5sq8l4z9mv-libtasn1-4.13
/nix/store/lzb04v1qrjnjp9kfjacfvndv50nxcszr-llvm-5.0.2
/nix/store/zgcy0qk34hhp7g4vvxs9yvwxf87pkmnc-lzip-1.20
```
