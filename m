From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: 4.15 -> 4.18.3
Date: Tue, 28 Aug 2018 00:08:54 +0000
Message-ID: <45337.c416408429@nixpkgs.nixlore.dev>
In-Reply-To: <45337@nixpkgs.nixlore.dev>
References: <45337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45337#issuecomment-416408429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45337&attempt_id=3414c4c4-1292-4c8e-bd43-1dba337d6fdc)

Attempted: linuxHeaders

Partial log (click to expand)
```
  INSTALL include/scsi/fc (4 files)
  INSTALL include/sound (16 files)
  INSTALL include/video (3 files)
  INSTALL include/xen (4 files)
  INSTALL include/asm (36 files)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4if443ivyk2kd9lcqaa361y8flzwbrvg-linux-headers-4.18.3
patching script interpreter paths in /nix/store/4if443ivyk2kd9lcqaa361y8flzwbrvg-linux-headers-4.18.3
checking for references to /build in /nix/store/4if443ivyk2kd9lcqaa361y8flzwbrvg-linux-headers-4.18.3...
/nix/store/4if443ivyk2kd9lcqaa361y8flzwbrvg-linux-headers-4.18.3
```
