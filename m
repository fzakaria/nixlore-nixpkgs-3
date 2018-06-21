From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 20:08:00 +0000
Message-ID: <42324.c399226671@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399226671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=465db702-d4dc-45fa-97bf-86ca1a906fbe)

Attempted: libselinux, libsepol, pcsclite, udisksMinimal, volume_key

Partial log (click to expand)
```
checking for references to /build in /nix/store/4xjxjajxgdg22vqfgzzrri4mc6aglqzw-udisks-2.7.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/j6hwyzn2bqip7zpvvslppzlkx7m2nnnb-udisks-2.7.6-dev
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6hwyzn2bqip7zpvvslppzlkx7m2nnnb-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/j6hwyzn2bqip7zpvvslppzlkx7m2nnnb-udisks-2.7.6-dev
checking for references to /build in /nix/store/j6hwyzn2bqip7zpvvslppzlkx7m2nnnb-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/71cxmwd4im3czr984cacxirjz2ahmm3v-udisks-2.7.6-devdoc
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/71cxmwd4im3czr984cacxirjz2ahmm3v-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/71cxmwd4im3czr984cacxirjz2ahmm3v-udisks-2.7.6-devdoc...
```
