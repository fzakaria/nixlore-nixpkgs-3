From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goa: fix and clean
Date: Thu, 09 Aug 2018 22:20:30 +0000
Message-ID: <44846.c411916533@nixpkgs.nixlore.dev>
In-Reply-To: <44846@nixpkgs.nixlore.dev>
References: <44846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44846#issuecomment-411916533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44846&attempt_id=1e90e2e4-5958-43dd-a770-16eb23154058)

Attempted: goa

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4k6p098h6nf782ir2q05vfxz4agd1pa0-goa-1.0.0-bin
shrinking /nix/store/4k6p098h6nf782ir2q05vfxz4agd1pa0-goa-1.0.0-bin/bin/goagen
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4k6p098h6nf782ir2q05vfxz4agd1pa0-goa-1.0.0-bin/bin 
patching script interpreter paths in /nix/store/4k6p098h6nf782ir2q05vfxz4agd1pa0-goa-1.0.0-bin
checking for references to /tmp/nix-build-goa-1.0.0.drv-0 in /nix/store/4k6p098h6nf782ir2q05vfxz4agd1pa0-goa-1.0.0-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/4k6p098h6nf782ir2q05vfxz4agd1pa0-goa-1.0.0-bin
```
