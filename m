From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-18.03] slurm: Fix CVE-2018-7033
Date: Mon, 30 Apr 2018 08:38:26 +0000
Message-ID: <39668.c385340352@nixpkgs.nixlore.dev>
In-Reply-To: <39668@nixpkgs.nixlore.dev>
References: <39668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39668#issuecomment-385340352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39668&attempt_id=6e0d0fe1-88b6-464a-87a7-38dad0246ffc)

Attempted: slurm, slurm-full

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3/lib  /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3/bin  /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3/sbin
patching script interpreter paths in /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3
checking for references to /build in /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3...
moving /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3/sbin/* to /nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/9sfkf90m97y9arsbsxc90i9cshmk4aag-slurm-17.11.3-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/9sfkf90m97y9arsbsxc90i9cshmk4aag-slurm-17.11.3-dev
checking for references to /build in /nix/store/9sfkf90m97y9arsbsxc90i9cshmk4aag-slurm-17.11.3-dev...
/nix/store/m422c9nfbbikwqjngbbk97m20g15k818-slurm-17.11.3
/nix/store/n6im6r2ql6v0cbs1v2pq0km9pin99cg4-slurm-17.11.3
```
