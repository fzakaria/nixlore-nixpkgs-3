From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Wed, 08 Aug 2018 18:12:17 +0000
Message-ID: <44739.c411501009@nixpkgs.nixlore.dev>
In-Reply-To: <44739@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#issuecomment-411501009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44739&attempt_id=021cbb7d-3577-4831-ab22-7b63308e1831)

Attempted: flex, jdupes, libbytesize, libndctl, pango, pmount, qt5.qtwebkit, texinfo, volume_key

Partial log (click to expand)
```
tar: binutils-2.30/bfd/coff-tic80.c: Cannot write: No space left on device
tar: binutils-2.30/bfd/coff-tic54x.c: Cannot write: No space left on device
tar: binutils-2.30/bfd/elf32-nios2.c: Cannot write: No space left on device
tar: binutils-2.30/bfd/pei-sh.c: Cannot write: No space left on device
tar: binutils-2.30/bfd/elf32-mt.c: Cannot write: No space left on device
tar: binutils-2.30/bfd/cpu-fr30.c: Cannot write: No space left on device
tar: binutils-2.30/bfd/cpu-m88k.c: Cannot write: No space left on device
error (ignored): aborting transaction: SQL logic error (in '/nix/var/nix/db/db.sqlite')
error (ignored): error while flushing bzip2 file
error: writing to file: No space left on device
```
