From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.10.1 -> 1.12.1
Date: Thu, 01 Nov 2018 22:46:41 +0000
Message-ID: <49616.c435212566@nixpkgs.nixlore.dev>
In-Reply-To: <49616@nixpkgs.nixlore.dev>
References: <49616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49616#issuecomment-435212566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49616&attempt_id=35a8fe4d-f64f-4f16-8ca5-4e9da8c672c2)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c8az88lfqqz0gda9wlh1g81p2lsickwx-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/c8az88lfqqz0gda9wlh1g81p2lsickwx-yarn2nix-1.0.0
/nix/store/c8az88lfqqz0gda9wlh1g81p2lsickwx-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/kxx2ajdplacafs0nbc7ldirnpmdjw92y-nodejs-8.12.0/bin/node"
/nix/store/xw35hp2q2i299qkxa32zynmn36anq8gv-yarn-1.12.1
/nix/store/c8az88lfqqz0gda9wlh1g81p2lsickwx-yarn2nix-1.0.0
```
