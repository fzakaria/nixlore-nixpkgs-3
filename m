From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 3.0.1 -> 3.1.0
Date: Fri, 11 May 2018 19:05:09 +0000
Message-ID: <40344.c388457346@nixpkgs.nixlore.dev>
In-Reply-To: <40344@nixpkgs.nixlore.dev>
References: <40344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40344#issuecomment-388457346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40344&attempt_id=ca1afd6c-e3be-4cc9-ab80-40561a141eea)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/bin/prun
shrinking /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/bin/orte-dvm
shrinking /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/bin/ompi_info
shrinking /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/bin/oshmem_info
gzipping man pages under /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/lib  /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0/bin
patching script interpreter paths in /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0
checking for references to /build in /nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0...
/nix/store/c1bas7mszncmfpggx081h9qblikvimaj-openmpi-3.1.0
```
