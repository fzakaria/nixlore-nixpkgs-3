From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sat, 14 Apr 2018 11:53:25 +0000
Message-ID: <38930.c381323899@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381323899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38930&attempt_id=3db68279-d593-4a96-a62c-0a397e989ca2)

Attempted: qemu_test_gtk

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dxjzcpjxgyy69hsxyrwblq4wx1mxhpi-qemu-host-cpu-only-for-vm-tests-2.11.1/libexec  /nix/store/6dxjzcpjxgyy69hsxyrwblq4wx1mxhpi-qemu-host-cpu-only-for-vm-tests-2.11.1/bin 
patching script interpreter paths in /nix/store/6dxjzcpjxgyy69hsxyrwblq4wx1mxhpi-qemu-host-cpu-only-for-vm-tests-2.11.1
checking for references to /build in /nix/store/6dxjzcpjxgyy69hsxyrwblq4wx1mxhpi-qemu-host-cpu-only-for-vm-tests-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/6dxjzcpjxgyy69hsxyrwblq4wx1mxhpi-qemu-host-cpu-only-for-vm-tests-2.11.1
```
