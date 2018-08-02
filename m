From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix libgpg-error cross build on armv7
Date: Thu, 02 Aug 2018 02:42:25 +0000
Message-ID: <44275.c409787597@nixpkgs.nixlore.dev>
In-Reply-To: <44275@nixpkgs.nixlore.dev>
References: <44275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44275#issuecomment-409787597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44275&attempt_id=fb179c69-c442-4fd5-abc2-9a0248ecee46)

Attempted: pkgsCross.armv7l-hf-multiplatform.libgpgerror

Partial log (click to expand)
```
armv7a-unknown-linux-gnueabihf-strip is /nix/store/2gl3my51rg60hdgbzspql1k79g3b8hmq-armv7a-unknown-linux-gnueabihf-binutils-2.30/bin/armv7a-unknown-linux-gnueabihf-strip
stripping (with command armv7a-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/qhnv0bwj44xwmss2if6nms6vhlyhz8qh-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev/bin
patching script interpreter paths in /nix/store/qhnv0bwj44xwmss2if6nms6vhlyhz8qh-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev
/nix/store/qhnv0bwj44xwmss2if6nms6vhlyhz8qh-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev/bin/gpgrt-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/qhnv0bwj44xwmss2if6nms6vhlyhz8qh-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev/bin/gpg-error-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qhnv0bwj44xwmss2if6nms6vhlyhz8qh-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s0xrccfp525fspb3aa5aifgh0jyvh0s6-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-info
armv7a-unknown-linux-gnueabihf-strip is /nix/store/2gl3my51rg60hdgbzspql1k79g3b8hmq-armv7a-unknown-linux-gnueabihf-binutils-2.30/bin/armv7a-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/s0xrccfp525fspb3aa5aifgh0jyvh0s6-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-info
checking for references to /build in /nix/store/s0xrccfp525fspb3aa5aifgh0jyvh0s6-libgpg-error-1.28-armv7a-unknown-linux-gnueabihf-info...
```
