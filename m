From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Fri, 22 Jun 2018 01:04:43 +0000
Message-ID: <42324.c399289013@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399289013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=3ef7d6fd-1228-4cd0-b675-781664bd764a)

Attempted: libblockdev, libselinux, libsepol, lvm2, ntfs3g, parted, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/i73llhviwbgvv7d45bn1m0avih8qlp5b-libblockdev-2.18-dev
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i73llhviwbgvv7d45bn1m0avih8qlp5b-libblockdev-2.18-dev/lib
patching script interpreter paths in /nix/store/i73llhviwbgvv7d45bn1m0avih8qlp5b-libblockdev-2.18-dev
checking for references to /build in /nix/store/i73llhviwbgvv7d45bn1m0avih8qlp5b-libblockdev-2.18-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vymba44m5pgxyjavrxnxqf0kdqv5c24l-libblockdev-2.18-devdoc
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vymba44m5pgxyjavrxnxqf0kdqv5c24l-libblockdev-2.18-devdoc
checking for references to /build in /nix/store/vymba44m5pgxyjavrxnxqf0kdqv5c24l-libblockdev-2.18-devdoc...
error: build of '/nix/store/26mpnwrilxi8sm7kz3bvqfwgxvyn5a10-udisks-2.7.6.drv' failed
```
