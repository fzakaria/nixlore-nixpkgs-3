From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.9-2 -> 18.08.0-1
Date: Sun, 02 Sep 2018 01:28:25 +0000
Message-ID: <45925.c417898474@nixpkgs.nixlore.dev>
In-Reply-To: <45925@nixpkgs.nixlore.dev>
References: <45925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45925#issuecomment-417898474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45925&attempt_id=c751955a-9f70-4612-86ea-3f59689e5af5)

Attempted: slurm

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1/lib  /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1/bin  /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1/sbin
patching script interpreter paths in /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1
checking for references to /build in /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1...
moving /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1/sbin/* to /nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/lvyqbbzjsikpzz9i71dscg04wf4ffh09-slurm-18.08.0-1-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lvyqbbzjsikpzz9i71dscg04wf4ffh09-slurm-18.08.0-1-dev
checking for references to /build in /nix/store/lvyqbbzjsikpzz9i71dscg04wf4ffh09-slurm-18.08.0-1-dev...
/nix/store/v3xik0rhnpdx8qhnm836d0lfvvnz7c7j-slurm-18.08.0-1
```
