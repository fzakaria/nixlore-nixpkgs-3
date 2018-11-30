From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Fri, 30 Nov 2018 17:20:16 +0000
Message-ID: <50900.c443275167@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-443275167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=8f7f8e47-8990-4233-bc03-79abbf91bf21)

Attempted: snakemake

Partial log (click to expand)
```
/build/snakemake-5.2.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2/lib  /nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2/bin
patching script interpreter paths in /nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2
checking for references to /build/ in /nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2...
wrapping `/nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2/bin/snakemake-bash-completion'...
wrapping `/nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2/bin/snakemake'...
/nix/store/nlblf344lfsfzgvdq1ybalj5f1lw5kx6-python3.7-snakemake-5.2.2
```
