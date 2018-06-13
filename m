From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zita-convolver: 3.1.0 -> 4.0.0
Date: Wed, 13 Jun 2018 14:52:55 +0000
Message-ID: <41924.c396966463@nixpkgs.nixlore.dev>
In-Reply-To: <41924@nixpkgs.nixlore.dev>
References: <41924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41924#issuecomment-396966463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41924&attempt_id=068b4be0-42c6-48ee-b55f-28d3b0ca04ae)

Attempted: zita-convolver

Partial log (click to expand)
```
install -m 755 libzita-convolver.so.4.0.0 /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0/lib
ln -sf libzita-convolver.so.4.0.0 /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0/lib/libzita-convolver.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0
shrinking /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0/lib/libzita-convolver.so.4.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0/lib
patching script interpreter paths in /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0
checking for references to /build in /nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0...
/nix/store/lwzj2cnmdah39z84i297brk6fxyw0m8v-zita-convolver-4.0.0
```
