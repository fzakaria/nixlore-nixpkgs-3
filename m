From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-18.03] slurm: 17.11.3 -> 17.11.5 (Fix CVE-2018-7033)
Date: Mon, 30 Apr 2018 15:56:33 +0000
Message-ID: <39688.c385442984@nixpkgs.nixlore.dev>
In-Reply-To: <39688@nixpkgs.nixlore.dev>
References: <39688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39688#issuecomment-385442984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39688&attempt_id=08472494-dff0-4c3b-8c5c-a5eba1e2ac04)

Attempted: slurm

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5/lib  /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5/bin  /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5/sbin
patching script interpreter paths in /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5
checking for references to /build in /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5...
moving /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5/sbin/* to /nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/c0fmczcfll461xq82yk4z87mc1wn9f8m-slurm-17.11.5-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c0fmczcfll461xq82yk4z87mc1wn9f8m-slurm-17.11.5-dev
checking for references to /build in /nix/store/c0fmczcfll461xq82yk4z87mc1wn9f8m-slurm-17.11.5-dev...
/nix/store/bz51703q68asa90sc94n23qm6mld7vfl-slurm-17.11.5
```
