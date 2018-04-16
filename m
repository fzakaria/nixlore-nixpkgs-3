From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Mon, 16 Apr 2018 08:20:32 +0000
Message-ID: <38930.c381518544@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381518544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38930&attempt_id=2c308a05-1585-487b-aabf-d426eef0c9e0)

Attempted: qemu_kvm

Partial log (click to expand)
```
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjijv7s7d6s5801ckh1r44rmik0y825m-qemu-host-cpu-only-2.11.1/libexec  /nix/store/xjijv7s7d6s5801ckh1r44rmik0y825m-qemu-host-cpu-only-2.11.1/bin
patching script interpreter paths in /nix/store/xjijv7s7d6s5801ckh1r44rmik0y825m-qemu-host-cpu-only-2.11.1
checking for references to /build in /nix/store/xjijv7s7d6s5801ckh1r44rmik0y825m-qemu-host-cpu-only-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/xjijv7s7d6s5801ckh1r44rmik0y825m-qemu-host-cpu-only-2.11.1
```
