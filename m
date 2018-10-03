From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.1 -> 0.9.2
Date: Wed, 03 Oct 2018 15:16:16 +0000
Message-ID: <47767.c426675846@nixpkgs.nixlore.dev>
In-Reply-To: <47767@nixpkgs.nixlore.dev>
References: <47767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47767#issuecomment-426675846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47767&attempt_id=f9e408de-438c-49de-89ba-ee76a6814842)

Attempted: libmesode

Partial log (click to expand)
```
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/mkdir -p '/nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2/include'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 mesode.h '/nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2/include'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/mkdir -p '/nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2/lib/pkgconfig'
 /nix/store/zyyw7qxpj1yri8xdasbm68ix3hwmly85-coreutils-8.30/bin/install -c -m 644 libmesode.pc '/nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libmesode-0.9.2.drv-0/source'
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2/lib
patching script interpreter paths in /nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2
/nix/store/h3sskm6csalziischqz05aql9d2dsk4y-libmesode-0.9.2
```
