From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carnix: 0.6.0 -> 0.6.5
Date: Sat, 03 Feb 2018 22:41:44 +0000
Message-ID: <34568.c362861398@nixpkgs.nixlore.dev>
In-Reply-To: <34568@nixpkgs.nixlore.dev>
References: <34568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34568#issuecomment-362861398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34568&attempt_id=b503596e-dde3-4616-ad90-22f49eeec51f)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13
shrinking /nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13/lib  /nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13/bin 
patching script interpreter paths in /nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13
checking for references to /tmp/nix-build-rust_cargo-vendor-0.1.13.drv-0 in /nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13...
/nix/store/4wgd8h36gwsgqy54p5dym4p8mbim22fj-rust_carnix-0.6.5
/nix/store/py8xdnl75mwkzxkdbkbczz0vr7s3w296-rust_cargo-vendor-0.1.13
```
