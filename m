From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucl: patch shebang configure so full-featured 'bash' is used, fix
Date: Sun, 04 Feb 2018 16:45:22 +0000
Message-ID: <34592.c362920894@nixpkgs.nixlore.dev>
In-Reply-To: <34592@nixpkgs.nixlore.dev>
References: <34592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34592#issuecomment-362920894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34592&attempt_id=d517fb3e-72a6-4bcc-a2c9-fc0113fea26a)

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-ucl-1.03.drv-0/ucl-1.03'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-ucl-1.03.drv-0/ucl-1.03'
make[1]: Leaving directory '/private/tmp/nix-build-ucl-1.03.drv-0/ucl-1.03'
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ap95r8i5ill02hisjw8ifmdjh4gkg1q1-ucl-1.03/lib
patching script interpreter paths in /nix/store/ap95r8i5ill02hisjw8ifmdjh4gkg1q1-ucl-1.03
/nix/store/ap95r8i5ill02hisjw8ifmdjh4gkg1q1-ucl-1.03
```
