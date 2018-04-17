From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Tue, 17 Apr 2018 02:59:47 +0000
Message-ID: <38930.c381817936@nixpkgs.nixlore.dev>
In-Reply-To: <38930@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#issuecomment-381817936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38930&attempt_id=3cee470f-135e-417f-ac5e-1fda820bffa3)

Attempted: qemu_kvm

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yf2q1pf2x8bf8p02nd6n6sdcr1i5vql7-qemu-host-cpu-only-2.11.1/libexec  /nix/store/yf2q1pf2x8bf8p02nd6n6sdcr1i5vql7-qemu-host-cpu-only-2.11.1/bin
patching script interpreter paths in /nix/store/yf2q1pf2x8bf8p02nd6n6sdcr1i5vql7-qemu-host-cpu-only-2.11.1
checking for references to /build in /nix/store/yf2q1pf2x8bf8p02nd6n6sdcr1i5vql7-qemu-host-cpu-only-2.11.1...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/yf2q1pf2x8bf8p02nd6n6sdcr1i5vql7-qemu-host-cpu-only-2.11.1
```
