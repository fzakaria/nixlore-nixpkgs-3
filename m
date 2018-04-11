From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efibootmgr: 15 -> 16
Date: Wed, 11 Apr 2018 08:21:43 +0000
Message-ID: <38737.c380369133@nixpkgs.nixlore.dev>
In-Reply-To: <38737@nixpkgs.nixlore.dev>
References: <38737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38737#issuecomment-380369133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38737&attempt_id=176260f4-fc7d-435b-ae4c-cb857cccf685)

Attempted: efibootmgr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16
shrinking /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16/sbin/efibootdump
shrinking /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16/sbin/efibootmgr
gzipping man pages under /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16/sbin
patching script interpreter paths in /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16
checking for references to /build in /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16...
moving /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16/sbin/* to /nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16/bin
/nix/store/x17glh3nrnjb5kjmvyb035z854rjhmh3-efibootmgr-16
```
