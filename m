From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Tue, 13 Nov 2018 21:38:28 +0000
Message-ID: <50212.c438447551@nixpkgs.nixlore.dev>
In-Reply-To: <50212@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#issuecomment-438447551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50212&attempt_id=b2cb1203-f698-4683-98b0-c68b70f7291f)

Attempted: libxml2, qemu, talloc, vde2

The following builds were skipped because they don't evaluate on x86_64-darwin: unscd

Partial log (click to expand)
```
find: '/nix/store/k6fb10fq5k24zxrpyxd0dngxiam3vf7j-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/k6fb10fq5k24zxrpyxd0dngxiam3vf7j-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/k6fb10fq5k24zxrpyxd0dngxiam3vf7j-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/k6fb10fq5k24zxrpyxd0dngxiam3vf7j-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/k6fb10fq5k24zxrpyxd0dngxiam3vf7j-qemu-3.0.0-ga': No such file or directory
find: '/nix/store/k6fb10fq5k24zxrpyxd0dngxiam3vf7j-qemu-3.0.0-ga': No such file or directory
/nix/store/fy1lmal54cgkr714fv1iy3m5wprjks2h-libxml2-2.9.8-bin
/nix/store/4fmxd0cc5ajjlxzna0yhixga3z93zi8l-qemu-3.0.0
/nix/store/aaq57h07ph8fxj1aqlwhzpwhszwqjmzr-talloc-2.1.14
/nix/store/kg78ci82c8z55qwgyazgvxwkcaf5v8y9-vde2-2.3.2
```
