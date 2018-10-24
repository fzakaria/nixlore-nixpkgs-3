From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.gsd: 1.5.2 -> 1.5.4
Date: Wed, 24 Oct 2018 15:24:00 +0000
Message-ID: <49025.c432704694@nixpkgs.nixlore.dev>
In-Reply-To: <49025@nixpkgs.nixlore.dev>
References: <49025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49025#issuecomment-432704694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49025&attempt_id=d29157f0-bc75-4a93-a485-654fb2c09acd)

Attempted: python36Packages.gsd

Partial log (click to expand)
```
Successfully installed gsd-1.5.4
/build/gsd-1.5.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/15f5wx1w7a42784600166i3fd2xms8b1-python3.6-gsd-1.5.4
shrinking /nix/store/15f5wx1w7a42784600166i3fd2xms8b1-python3.6-gsd-1.5.4/lib/python3.6/site-packages/gsd/fl.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/15f5wx1w7a42784600166i3fd2xms8b1-python3.6-gsd-1.5.4/lib
patching script interpreter paths in /nix/store/15f5wx1w7a42784600166i3fd2xms8b1-python3.6-gsd-1.5.4
checking for references to /build in /nix/store/15f5wx1w7a42784600166i3fd2xms8b1-python3.6-gsd-1.5.4...
/nix/store/15f5wx1w7a42784600166i3fd2xms8b1-python3.6-gsd-1.5.4
```
