From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: 18.08.1.1 -> 18.08.3.1, pyslurm: 20180908 -> 18.08.3
Date: Sat, 27 Oct 2018 20:36:48 +0000
Message-ID: <49309.c433653331@nixpkgs.nixlore.dev>
In-Reply-To: <49309@nixpkgs.nixlore.dev>
References: <49309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49309#issuecomment-433653331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49309&attempt_id=83650582-216b-415f-a52b-232fb877091a)

Attempted: python36Packages.pyslurm

Partial log (click to expand)
```
Successfully installed pyslurm-18.8.3.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a7i307xc98czxkw5dc5g2f54z4d7z0ps-python3.6-pyslurm-18-08-3
shrinking /nix/store/a7i307xc98czxkw5dc5g2f54z4d7z0ps-python3.6-pyslurm-18-08-3/lib/python3.6/site-packages/pyslurm/pyslurm.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7i307xc98czxkw5dc5g2f54z4d7z0ps-python3.6-pyslurm-18-08-3/lib
patching script interpreter paths in /nix/store/a7i307xc98czxkw5dc5g2f54z4d7z0ps-python3.6-pyslurm-18-08-3
checking for references to /build in /nix/store/a7i307xc98czxkw5dc5g2f54z4d7z0ps-python3.6-pyslurm-18-08-3...
/nix/store/a7i307xc98czxkw5dc5g2f54z4d7z0ps-python3.6-pyslurm-18-08-3
```
