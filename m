From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 13:45:55 +0000
Message-ID: <41031.c392531183@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392531183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=8ed02269-a59b-455b-a640-c731d642f4eb)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524//lib/systemd'
install: creating directory '/nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524/lib  /nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524/bin
patching script interpreter paths in /nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524
/nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/jyvcdabalwbgb29513qsim5251zmir3c-wireguard-tools-0.0.20180524
```
