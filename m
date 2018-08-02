From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix libgpg-error cross build on armv7
Date: Thu, 02 Aug 2018 03:55:05 +0000
Message-ID: <44275.c409797778@nixpkgs.nixlore.dev>
In-Reply-To: <44275@nixpkgs.nixlore.dev>
References: <44275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44275#issuecomment-409797778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44275&attempt_id=39bf91f4-35e0-4c73-ba87-2a6ea16dd710)

Attempted: pkgsCross.armv7l-hf-multiplatform.libgpgerror

Partial log (click to expand)
```
stripping (with command armv7a-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/c68z0qwdqq0zv7nkvydvhzbq09z5k4yx-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev/bin
patching script interpreter paths in /nix/store/c68z0qwdqq0zv7nkvydvhzbq09z5k4yx-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev
/nix/store/c68z0qwdqq0zv7nkvydvhzbq09z5k4yx-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/c68z0qwdqq0zv7nkvydvhzbq09z5k4yx-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c68z0qwdqq0zv7nkvydvhzbq09z5k4yx-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8n4ds1h9ajgaacs48lv6glsg2k74r98y-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-info
armv7a-unknown-linux-gnueabihf-strip is /nix/store/2l8s7g3lpriblljxmqmwxd8q11v9nrjl-armv7a-unknown-linux-gnueabihf-binutils-2.30/bin/armv7a-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/8n4ds1h9ajgaacs48lv6glsg2k74r98y-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-info
checking for references to /build in /nix/store/8n4ds1h9ajgaacs48lv6glsg2k74r98y-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-info...
/nix/store/b8qkqdw2ham1dw104z6916i9a0vq9rgz-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf
```
