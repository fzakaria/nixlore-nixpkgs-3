From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm-spank-x11: init at 0.2.5
Date: Sat, 10 Feb 2018 21:46:49 +0000
Message-ID: <32774.c364696661@nixpkgs.nixlore.dev>
In-Reply-To: <32774@nixpkgs.nixlore.dev>
References: <32774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32774#issuecomment-364696661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.32774&attempt_id=6499439f-bcc9-47f4-a580-d8ea40a0727d)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5
shrinking /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5/lib/x11.so
shrinking /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5/bin/slurm-spank-x11
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5/lib  /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5/bin
patching script interpreter paths in /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5
checking for references to /build in /nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5...
/nix/store/l6z9faaimrbkrwf104swqlspf7r3cc2n-slurm-spank-x11-0.2.5
```
