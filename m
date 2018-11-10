From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.2 -> 3.1.3
Date: Sat, 10 Nov 2018 16:14:03 +0000
Message-ID: <50164.c437594945@nixpkgs.nixlore.dev>
In-Reply-To: <50164@nixpkgs.nixlore.dev>
References: <50164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50164#issuecomment-437594945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50164&attempt_id=784bb7f2-3110-4288-8bf0-2f9a2104e4e5)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/bin/orterun
shrinking /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/bin/orte-ps
shrinking /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/bin/prun
shrinking /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/bin/ompi_info
gzipping man pages under /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/lib  /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3/bin
patching script interpreter paths in /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3
checking for references to /build in /nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3...
/nix/store/ys0zaa30qm2h46iac99af87w8w7bfywq-openmpi-3.1.3
```
