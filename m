From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/qemu: tell qemu where to find smbd
Date: Sun, 10 Jun 2018 22:16:12 +0000
Message-ID: <41615.c396086442@nixpkgs.nixlore.dev>
In-Reply-To: <41615@nixpkgs.nixlore.dev>
References: <41615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41615#issuecomment-396086442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41615&attempt_id=55117f2e-ee96-452c-a03f-5eb2dafebfe2)

Attempted: qemu_kvm

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vmcjql7ghnnpsj1p31b8hy66fvlds22c-qemu-host-cpu-only-2.12.0
checking for references to /build in /nix/store/vmcjql7ghnnpsj1p31b8hy66fvlds22c-qemu-host-cpu-only-2.12.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
/nix/store/vmcjql7ghnnpsj1p31b8hy66fvlds22c-qemu-host-cpu-only-2.12.0
```
