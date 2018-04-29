From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-17.09] slurm: Fix CVE-2018-7033
Date: Sun, 29 Apr 2018 04:56:35 +0000
Message-ID: <39667.c385225959@nixpkgs.nixlore.dev>
In-Reply-To: <39667@nixpkgs.nixlore.dev>
References: <39667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39667#issuecomment-385225959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39667&attempt_id=e964773c-e5f8-4186-925b-251dbf64d2d8)

Attempted: slurm

Partial log (click to expand)
```
shrinking /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/sbin/slurmstepd
shrinking /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/sbin/slurmdbd
gzipping man pages under /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/share/man/
stripping (with flags -S) in /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/lib  /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/bin  /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/sbin
patching script interpreter paths in /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9
checking for references to /build in /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9...
moving /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/sbin/* to /nix/store/j9xqaa6qqdxy83n08kvlhajgxgvlkykl-slurm-17.02.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2x8w49gqrjhjrj9splaw265szyvpzhd5-slurm-17.02.9-dev
patching script interpreter paths in /nix/store/2x8w49gqrjhjrj9splaw265szyvpzhd5-slurm-17.02.9-dev
checking for references to /build in /nix/store/2x8w49gqrjhjrj9splaw265szyvpzhd5-slurm-17.02.9-dev...
```
