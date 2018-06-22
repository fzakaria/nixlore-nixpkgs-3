From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Fri, 22 Jun 2018 01:47:05 +0000
Message-ID: <42324.c399295199@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399295199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=cb284701-afe6-40f4-8ce4-61370db44861)

Attempted: libblockdev, libselinux, libsepol, lvm2, ntfs3g, parted, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```
checking for references to /build in /nix/store/jkpmg9lw1karh97wq6k72z7iw0dmyk7k-udisks-2.7.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/y2ahbz6ar2msykmzjajjl4p5jyp4midn-udisks-2.7.6-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y2ahbz6ar2msykmzjajjl4p5jyp4midn-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/y2ahbz6ar2msykmzjajjl4p5jyp4midn-udisks-2.7.6-dev
checking for references to /build in /nix/store/y2ahbz6ar2msykmzjajjl4p5jyp4midn-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/5xgb8wps24fymd8qwgz3dykf903vmxsr-udisks-2.7.6-devdoc
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5xgb8wps24fymd8qwgz3dykf903vmxsr-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/5xgb8wps24fymd8qwgz3dykf903vmxsr-udisks-2.7.6-devdoc...
```
