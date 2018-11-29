From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Thu, 29 Nov 2018 20:54:05 +0000
Message-ID: <50900.c442989341@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-442989341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=45c63c97-57f6-4e88-8156-9f4bd4a53a81)

Attempted: libcondordrmaa, snakemake

Partial log (click to expand)
```
a - iniparser.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qy74d163nvpqs3a8j4z2fcfa69wkh5gp-libcondordrmaa-1.6.2
shrinking /nix/store/qy74d163nvpqs3a8j4z2fcfa69wkh5gp-libcondordrmaa-1.6.2/lib/libdrmaa.so
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qy74d163nvpqs3a8j4z2fcfa69wkh5gp-libcondordrmaa-1.6.2/lib
patching script interpreter paths in /nix/store/qy74d163nvpqs3a8j4z2fcfa69wkh5gp-libcondordrmaa-1.6.2
checking for references to /build in /nix/store/qy74d163nvpqs3a8j4z2fcfa69wkh5gp-libcondordrmaa-1.6.2...
error: build of '/nix/store/ghg0c3xdpkx1f0jb2j2rhq3n9b61sjpg-python3.7-snakemake-5.2.2.drv' failed
```
