From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.websockets: 6.0 -> 7.0
Date: Fri, 09 Nov 2018 00:14:11 +0000
Message-ID: <49959.c437203735@nixpkgs.nixlore.dev>
In-Reply-To: <49959@nixpkgs.nixlore.dev>
References: <49959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49959#issuecomment-437203735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49959&attempt_id=498d6bf1-e797-44ab-99ec-7635a95c7fde)

Attempted: python36Packages.websockets

Partial log (click to expand)
```
Successfully installed websockets-7.0
/build/websockets-7.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jpczxcn85037yw4vz2qnbnj7abxz9xs6-python3.6-websockets-7.0
shrinking /nix/store/jpczxcn85037yw4vz2qnbnj7abxz9xs6-python3.6-websockets-7.0/lib/python3.6/site-packages/websockets/speedups.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jpczxcn85037yw4vz2qnbnj7abxz9xs6-python3.6-websockets-7.0/lib
patching script interpreter paths in /nix/store/jpczxcn85037yw4vz2qnbnj7abxz9xs6-python3.6-websockets-7.0
checking for references to /build in /nix/store/jpczxcn85037yw4vz2qnbnj7abxz9xs6-python3.6-websockets-7.0...
/nix/store/jpczxcn85037yw4vz2qnbnj7abxz9xs6-python3.6-websockets-7.0
```
