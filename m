From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gromacs: 4.6.7 -> 2018
Date: Thu, 08 Mar 2018 23:40:46 +0000
Message-ID: <36582.c371663461@nixpkgs.nixlore.dev>
In-Reply-To: <36582@nixpkgs.nixlore.dev>
References: <36582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36582#issuecomment-371663461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36582&attempt_id=2b014704-2808-406d-aa14-46afdff53f8c)

Partial log (click to expand)
```
-- Installing: /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018/bin/gmx-completion-gmx.bash
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018
shrinking /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018/bin/gmx
shrinking /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018/lib/libgromacs.so.3.0.0
gzipping man pages under /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018/lib  /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018/bin 
patching script interpreter paths in /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018
checking for references to /tmp/nix-build-gromacs-2018.drv-0 in /nix/store/i2ls9z094j6a3vqvq6gz4hyhl86dh31d-gromacs-2018...
```
