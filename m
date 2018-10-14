From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 18.08.0-1 -> 18.08.1.1
Date: Sun, 14 Oct 2018 01:34:46 +0000
Message-ID: <48357.c429588968@nixpkgs.nixlore.dev>
In-Reply-To: <48357@nixpkgs.nixlore.dev>
References: <48357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48357#issuecomment-429588968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48357&attempt_id=2bd03014-ccef-44e7-b0de-be873e57baee)

Attempted: slurm

Partial log (click to expand)
```
gzipping man pages under /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1/lib  /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1/bin  /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1/sbin
patching script interpreter paths in /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1
checking for references to /build in /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1...
moving /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1/sbin/* to /nix/store/yiipa5z9pqap76jlfigrm2izb41m08yy-slurm-18.08.1.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/27rcr9kggs0is91gfs2dvhg8qr9d3r98-slurm-18.08.1.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/27rcr9kggs0is91gfs2dvhg8qr9d3r98-slurm-18.08.1.1-dev
checking for references to /build in /nix/store/27rcr9kggs0is91gfs2dvhg8qr9d3r98-slurm-18.08.1.1-dev...
```
