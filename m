From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Thu, 11 Oct 2018 22:13:14 +0000
Message-ID: <45282.c429136982@nixpkgs.nixlore.dev>
In-Reply-To: <45282@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#issuecomment-429136982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45282&attempt_id=513412fc-c8c1-46c5-b1f6-53e0d7e457f7)

Attempted: pkgsCross.armv7l-hf-multiplatform.systemd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sizfrpxvgyps5c0q1kf8j5da4m8y9cvm-gnu-efi-3.0.8-armv7l-unknown-linux-gnueabihf
shrinking /nix/store/sizfrpxvgyps5c0q1kf8j5da4m8y9cvm-gnu-efi-3.0.8-armv7l-unknown-linux-gnueabihf/lib/crt0-efi-arm.o
wrong ELF type
armv7l-unknown-linux-gnueabihf-strip is /nix/store/4rvcfng3ficml932m928w9mbfqhvn54z-armv7l-unknown-linux-gnueabihf-binutils-2.30/bin/armv7l-unknown-linux-gnueabihf-strip
stripping (with command armv7l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/sizfrpxvgyps5c0q1kf8j5da4m8y9cvm-gnu-efi-3.0.8-armv7l-unknown-linux-gnueabihf/lib
patching script interpreter paths in /nix/store/sizfrpxvgyps5c0q1kf8j5da4m8y9cvm-gnu-efi-3.0.8-armv7l-unknown-linux-gnueabihf
checking for references to /build in /nix/store/sizfrpxvgyps5c0q1kf8j5da4m8y9cvm-gnu-efi-3.0.8-armv7l-unknown-linux-gnueabihf...
wrong ELF type
cannot build derivation '/nix/store/jwv7r2wn2c75qwxjq4bg80lbc9vb4l9k-systemd-239-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jwv7r2wn2c75qwxjq4bg80lbc9vb4l9k-systemd-239-armv7l-unknown-linux-gnueabihf.drv' failed
```
