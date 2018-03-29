From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.11.3 -> 17.11.5
Date: Thu, 29 Mar 2018 17:19:22 +0000
Message-ID: <38051.c377308302@nixpkgs.nixlore.dev>
In-Reply-To: <38051@nixpkgs.nixlore.dev>
References: <38051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38051#issuecomment-377308302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38051&attempt_id=e52368ee-86fe-4bd3-b325-df5d645aacc5)

Attempted: slurm

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5/lib  /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5/bin  /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5/sbin
patching script interpreter paths in /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5
checking for references to /build in /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5...
moving /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5/sbin/* to /nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/vymghijfs9ly2nn6rwkpslwzcgcshz34-slurm-17.11.5-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/vymghijfs9ly2nn6rwkpslwzcgcshz34-slurm-17.11.5-dev
checking for references to /build in /nix/store/vymghijfs9ly2nn6rwkpslwzcgcshz34-slurm-17.11.5-dev...
/nix/store/w34h9jsdlagd21664708gf2zns2cdydl-slurm-17.11.5
```
