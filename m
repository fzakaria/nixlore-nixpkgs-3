From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: enable parallel building; allow embed script
Date: Tue, 13 Feb 2018 15:28:48 +0000
Message-ID: <34935.c365301107@nixpkgs.nixlore.dev>
In-Reply-To: <34935@nixpkgs.nixlore.dev>
References: <34935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34935#issuecomment-365301107
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34935&attempt_id=d3d52a7c-583a-4a05-94f3-b8daf1aef80b)

Partial log (click to expand)
```

===========================================================
rm bin/10ec8139.rom.zinfo bin/1af41000.rom.zbin bin/version.ipxe.dsk.o bin/1af41000.rom.bin bin/ipxe.pxe.zinfo bin/ipxe.lkrn.zbin bin/ipxe.dsk.zinfo bin/version.undionly.kpxe.o bin/rtl8139.rom.zinfo bin/15ad07b0.rom.zbin bin/8086100f.mrom.zbin bin/rtl8139.rom.bin bin/version.1af41000.rom.o bin/808610d3.mrom.zbin bin/ipxe.hd.zbin bin/undionly.kpxe.zinfo bin/ipxe.hd.bin bin/10500940.rom.bin bin/80861209.rom.zbin bin/8086100f.mrom.zinfo bin/version.10500940.rom.o bin/8086100e.mrom.zbin bin/10ec8139.rom.bin bin/version.ipxe.hd.o bin/15ad07b0.rom.bin bin/version.15ad07b0.rom.o bin/808610d3.mrom.bin bin/ipxe.hd bin/version.808610d3.mrom.o bin/8086100e.mrom.zinfo bin/ipxe.hd.zinfo bin/ipxe.dsk.zbin bin/version.ipxe.pxe.o bin/8086100f.mrom.bin bin/rtl8139.rom.zbin bin/1af41000.rom.zinfo bin/8086100e.mrom.bin bin/10ec8139.rom.zbin bin/15ad07b0.rom.zinfo bin/version.10ec8139.rom.o bin/ipxe.pxe.zbin bin/version.10222000.rom.o bin/version.ipxe.lkrn.o bin/ipxe.pxe.bin bin/ipxe.lkrn.bin bin/undionly.kpxe.bin bin/ipxe.dsk.bin bin/version.8086100e.mrom.o bin/10222000.rom.bin bin/version.80861209.rom.o bin/10222000.rom.zbin bin/10222000.rom.zinfo bin/80861209.rom.zinfo bin/808610d3.mrom.zinfo bin/ipxe.lkrn.zinfo bin/10500940.rom.zbin bin/80861209.rom.bin bin/version.8086100f.mrom.o bin/10500940.rom.zinfo bin/undionly.kpxe.zbin bin/version.rtl8139.rom.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g52gh0ah9jnscg3kpvp53v35zqg6qw4x-ipxe-20170922-74d90b3
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/g52gh0ah9jnscg3kpvp53v35zqg6qw4x-ipxe-20170922-74d90b3
checking for references to /tmp/nix-build-ipxe-20170922-74d90b3.drv-0 in /nix/store/g52gh0ah9jnscg3kpvp53v35zqg6qw4x-ipxe-20170922-74d90b3...
/nix/store/g52gh0ah9jnscg3kpvp53v35zqg6qw4x-ipxe-20170922-74d90b3
```
