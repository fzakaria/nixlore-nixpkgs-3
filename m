From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/qemu: tell qemu where to find smbd
Date: Sun, 10 Jun 2018 21:43:00 +0000
Message-ID: <41615.c396084223@nixpkgs.nixlore.dev>
In-Reply-To: <41615@nixpkgs.nixlore.dev>
References: <41615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41615#issuecomment-396084223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41615&attempt_id=014482cc-e4f4-4cb4-b4be-aba718f519ba)

Attempted: qemu_kvm

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/z7f7xr2ivhw94maiyb5rdjdv92lzr2js-qemu-host-cpu-only-2.12.0
checking for references to /build in /nix/store/z7f7xr2ivhw94maiyb5rdjdv92lzr2js-qemu-host-cpu-only-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
/nix/store/z7f7xr2ivhw94maiyb5rdjdv92lzr2js-qemu-host-cpu-only-2.12.0
```
