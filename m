From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 4.15 -> 4.15.10
Date: Wed, 21 Mar 2018 01:45:56 +0000
Message-ID: <37497.c374813270@nixpkgs.nixlore.dev>
In-Reply-To: <37497@nixpkgs.nixlore.dev>
References: <37497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37497#issuecomment-374813270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37497&attempt_id=e911f9ec-0537-4e7d-90f5-214e40df2136)

Attempted: linuxHeaders

Partial log (click to expand)
```
  INSTALL include/scsi/fc (4 files)
  INSTALL include/sound (15 files)
  INSTALL include/video (3 files)
  INSTALL include/xen (4 files)
  INSTALL include/asm (63 files)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sklb3i3iiy58pwd9yrrr2h6jh8p60q53-linux-headers-4.15.10
patching script interpreter paths in /nix/store/sklb3i3iiy58pwd9yrrr2h6jh8p60q53-linux-headers-4.15.10
checking for references to /tmp/nix-build-linux-headers-4.15.10.drv-0 in /nix/store/sklb3i3iiy58pwd9yrrr2h6jh8p60q53-linux-headers-4.15.10...
/nix/store/sklb3i3iiy58pwd9yrrr2h6jh8p60q53-linux-headers-4.15.10
```
