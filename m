From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.0-1 -> 18.08.1.1
Date: Sun, 14 Oct 2018 01:33:51 +0000
Message-ID: <48357.c429588937@nixpkgs.nixlore.dev>
In-Reply-To: <48357@nixpkgs.nixlore.dev>
References: <48357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48357#issuecomment-429588937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48357&attempt_id=2daeda36-9026-4f03-bd92-e2599d7bfba6)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1/lib  /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1/bin  /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1/sbin
patching script interpreter paths in /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1
checking for references to /build in /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1...
moving /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1/sbin/* to /nix/store/wql7rhp06nfljaig77vhsn7gy0j7g68f-slurm-18.08.1.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xvp0123nqqysy1f1j3lxn2x8nl8kb6c0-slurm-18.08.1.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xvp0123nqqysy1f1j3lxn2x8nl8kb6c0-slurm-18.08.1.1-dev
checking for references to /build in /nix/store/xvp0123nqqysy1f1j3lxn2x8nl8kb6c0-slurm-18.08.1.1-dev...
```
