From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.4.29 -> 1.4.30
Date: Tue, 25 Sep 2018 15:03:23 +0000
Message-ID: <47332.c424380814@nixpkgs.nixlore.dev>
In-Reply-To: <47332@nixpkgs.nixlore.dev>
References: <47332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47332#issuecomment-424380814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47332&attempt_id=c106ddf5-a66f-4a06-98cc-639db8f413f8)

Attempted: ccid

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/ccid-1.4.30'
make[1]: Leaving directory '/build/ccid-1.4.30'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zxifv8c8d7qwbwn9wblajn0p0dz3shzr-ccid-1.4.30
shrinking /nix/store/zxifv8c8d7qwbwn9wblajn0p0dz3shzr-ccid-1.4.30/pcsc/drivers/ifd-ccid.bundle/Contents/Linux/libccid.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zxifv8c8d7qwbwn9wblajn0p0dz3shzr-ccid-1.4.30
checking for references to /build in /nix/store/zxifv8c8d7qwbwn9wblajn0p0dz3shzr-ccid-1.4.30...
/nix/store/zxifv8c8d7qwbwn9wblajn0p0dz3shzr-ccid-1.4.30
```
