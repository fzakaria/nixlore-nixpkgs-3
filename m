From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.3 -> 17.11.4
Date: Thu, 15 Mar 2018 16:01:24 +0000
Message-ID: <37117.c373428740@nixpkgs.nixlore.dev>
In-Reply-To: <37117@nixpkgs.nixlore.dev>
References: <37117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37117#issuecomment-373428740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37117&attempt_id=a9537b63-63cd-4679-be63-dce898f9f6ce)

Attempted: slurm

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4/lib  /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4/bin  /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4/sbin
patching script interpreter paths in /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4
checking for references to /build in /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4...
moving /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4/sbin/* to /nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/m1pxqw9fz98wpsvpn7pqalxkk1nnvka7-slurm-17.11.4-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/m1pxqw9fz98wpsvpn7pqalxkk1nnvka7-slurm-17.11.4-dev
checking for references to /build in /nix/store/m1pxqw9fz98wpsvpn7pqalxkk1nnvka7-slurm-17.11.4-dev...
/nix/store/fwvhrshdnxz7c64x8gsly4iyvwvg6wmg-slurm-17.11.4
```
