From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel-headers: 4.15 -> 4.18.3
Date: Sun, 19 Aug 2018 16:17:59 +0000
Message-ID: <45337.c414138354@nixpkgs.nixlore.dev>
In-Reply-To: <45337@nixpkgs.nixlore.dev>
References: <45337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45337#issuecomment-414138354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45337&attempt_id=566a1e2d-eaac-46cb-a9ee-214105145037)

Attempted: linuxHeaders

Partial log (click to expand)
```
  INSTALL include/scsi/fc (4 files)
  INSTALL include/sound (16 files)
  INSTALL include/video (3 files)
  INSTALL include/xen (4 files)
  INSTALL include/asm (36 files)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1009wg8r3f7wavmp8jp0lvnl9k67hs3g-linux-headers-4.18.3
patching script interpreter paths in /nix/store/1009wg8r3f7wavmp8jp0lvnl9k67hs3g-linux-headers-4.18.3
checking for references to /build in /nix/store/1009wg8r3f7wavmp8jp0lvnl9k67hs3g-linux-headers-4.18.3...
/nix/store/1009wg8r3f7wavmp8jp0lvnl9k67hs3g-linux-headers-4.18.3
```
