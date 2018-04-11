From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 15 -> 16
Date: Wed, 11 Apr 2018 08:21:22 +0000
Message-ID: <38737.c380369033@nixpkgs.nixlore.dev>
In-Reply-To: <38737@nixpkgs.nixlore.dev>
References: <38737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38737#issuecomment-380369033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38737&attempt_id=1f2980e4-f760-4aba-a024-13134113ca54)

Attempted: efibootmgr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16
shrinking /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16/sbin/efibootmgr
shrinking /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16/sbin/efibootdump
gzipping man pages under /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16/sbin
patching script interpreter paths in /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16
checking for references to /tmp/nix-build-efibootmgr-16.drv-0 in /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16...
moving /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16/sbin/* to /nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16/bin
/nix/store/vfs7k6wfqa5xci24ckn8i28qkksw7wam-efibootmgr-16
```
